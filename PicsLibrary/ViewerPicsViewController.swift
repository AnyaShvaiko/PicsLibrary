//
//  ViewerPicsViewController.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 15.01.26.
//

import UIKit
import SnapKit

class ViewerPicsViewController: UIViewController {
    
    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("← Back".localized, for: .normal)
        return button
    }()
    
    private let deleteButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: Constants.ObjectName.delete), for: .normal)
        button.tintColor = .red
        return button
    }()
    
    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .clear
        imageView.isUserInteractionEnabled = true
        return imageView
    }()
    
    private let descriptionTextField: UITextField = {
        let textField = UITextField()
        textField.borderStyle = .none
        textField.placeholder = "Enter description".localized
        textField.textAlignment = .center
        textField.backgroundColor = .systemGray6
        textField.layer.borderColor = UIColor.systemPink.cgColor
        textField.layer.borderWidth = Constants.Layout.borderWidth
        textField.layer.cornerRadius = Constants.Layout.cornerRadius
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: Constants.Layout.textFieldLeftViewWidth, height: 0))
        textField.leftViewMode = .always
        return textField
    }()
    
    private let heartButton: UIButton = {
        let button = UIButton(type: .system)
        button.tintColor = .red
        return button
    }()
    
    private let leftButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("←", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: Constants.FontSize.arrowButton, weight: .bold)
        button.tintColor = .black
        button.layer.cornerRadius = Constants.Layout.arrowButtonCornerRadius
        return button
    }()
    
    private let rightButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("→", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: Constants.FontSize.arrowButton, weight: .bold)
        button.tintColor = .black
        button.layer.cornerRadius = Constants.Layout.arrowButtonCornerRadius
        return button
    }()
    
    var storedImages: [StoredImage] = []
    var selectedIndex: Int = 0
    private let saveLoadManager = SaveLoadManager()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureUI()
        setupGestures()
        setupActions()
        
        storedImages = saveLoadManager.loadStoredImages()
        
        if !storedImages.isEmpty && selectedIndex >= storedImages.count {
            selectedIndex = storedImages.count - 1
        }
        updateUI()
        
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(newImageAdded),
            name: .newImageAdded,
            object: nil
        )
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view.addGradient(style: .viewerSoft)
        
        leftButton.addGradient(style: .viewerBright)
        rightButton.addGradient(style: .viewerBright)
    }
    
    
    private func configureUI() {
        
        view.backgroundColor = .white
        view.addSubview(imageView)
        view.addSubview(descriptionTextField)
        view.addSubview(heartButton)
        view.addSubview(leftButton)
        view.addSubview(rightButton)
        view.addSubview(backButton)
        view.addSubview(deleteButton)
        
        imageView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Constants.Layout.viewerImageTopOffset)
            make.left.right.equalToSuperview()
            make.height.equalToSuperview().multipliedBy(0.45)
        }
        
        descriptionTextField.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(Constants.Layout.descriptionTopOffset)
            make.left.right.equalToSuperview().inset(Constants.Layout.sideInset)
            make.height.equalTo(Constants.Layout.textFieldHeight)
        }
        
        leftButton.snp.makeConstraints { make in
            make.top.equalTo(descriptionTextField.snp.bottom).offset(Constants.Layout.sideInset)
            make.left.equalToSuperview().offset(Constants.Layout.arrowButtonSideInset)
            make.width.height.equalTo(Constants.Layout.heartButtonSize)
        }
        
        heartButton.snp.makeConstraints { make in
            make.centerY.equalTo(leftButton)
            make.centerX.equalToSuperview()
            make.width.height.equalTo(Constants.Layout.heartButtonSize)
        }
        
        rightButton.snp.makeConstraints { make in
            make.top.equalTo(descriptionTextField.snp.bottom).offset(Constants.Layout.sideInset)
            make.right.equalToSuperview().offset(-Constants.Layout.arrowButtonSideInset)
            make.width.height.equalTo(Constants.Layout.heartButtonSize)
        }
        
        backButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Constants.Layout.backButtonTopOffset)
            make.left.equalToSuperview().offset(Constants.Layout.sideInset)
        }
        
        deleteButton.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.right.equalToSuperview().offset(-Constants.Layout.sideInset)
            make.width.height.equalTo(Constants.Layout.buttonSize)
        }
    }
    
    @objc private func newImageAdded() {
        let loaded = saveLoadManager.loadStoredImages()
        guard !loaded.isEmpty else { return }
        
        storedImages = loaded
        selectedIndex = storedImages.count - 1
        updateUI()
    }
    
    private func setupActions() {
        let heartButtonAction = UIAction { _ in
            self.putLike()
        }
        heartButton.addAction(heartButtonAction, for: .touchUpInside)
        
        let leftButtonAction = UIAction { _ in
            self.previousImage()
        }
        leftButton.addAction(leftButtonAction, for: .touchUpInside)
        
        let rightButtonAction = UIAction { _ in
            self.nextImage()
        }
        rightButton.addAction(rightButtonAction, for: .touchUpInside)
        
        let backButtonAction = UIAction { _ in
            self.backTapped()
        }
        backButton.addAction(backButtonAction, for: .touchUpInside)
        
        let deleteButtonAction = UIAction { _ in
            self.deleteTapped()
        }
        deleteButton.addAction(deleteButtonAction, for: .touchUpInside)
        
        descriptionTextField.addTarget(
            self,
            action: #selector(descriptionChanged),
            for: .editingChanged
        )
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(openFullScreen))
        imageView.addGestureRecognizer(tap)
    }
    
    private func setupGestures() {
        let swipeLeft = UISwipeGestureRecognizer(target: self, action: #selector(nextImage))
        swipeLeft.direction = .left
        view.addGestureRecognizer(swipeLeft)
        
        let swipeRight = UISwipeGestureRecognizer(target: self, action: #selector(previousImage))
        swipeRight.direction = .right
        view.addGestureRecognizer(swipeRight)
        
    }
    
    private func updateUI() {
        guard storedImages.indices.contains(selectedIndex) else {
            imageView.image = nil
            descriptionTextField.text = ""
            heartButton.setImage(UIImage(systemName: Constants.ObjectName.heart), for: .normal)
            return
        }
        
        let current = storedImages[selectedIndex]
        
        imageView.image = saveLoadManager.loadImage(named: current.fileName)
        descriptionTextField.text = current.description
        let heartName = current.isLiked ? Constants.ObjectName.heartFill : Constants.ObjectName.heart
        heartButton.setImage(UIImage(systemName: heartName), for: .normal)
    }
    
    @objc private func previousImage() {
        guard !storedImages.isEmpty else { return }
        let prevIndex = (selectedIndex - 1 + storedImages.count) % storedImages.count
        animateTransition(to: prevIndex, fromRight: false)
    }
    
    @objc private func nextImage() {
        guard !storedImages.isEmpty else { return }
        let nextIndex = (selectedIndex + 1) % storedImages.count
        animateTransition(to: nextIndex, fromRight: true)
    }
    
    private func animateTransition(to newIndex: Int, fromRight: Bool) {
        guard storedImages.indices.contains(newIndex) else { return }
        let startX = fromRight ? view.frame.width : -view.frame.width
        let temporaryImageView = UIImageView(frame: imageView.frame.offsetBy(dx: startX, dy: 0))
        temporaryImageView.contentMode = .scaleAspectFit
        
        if let loadedImage = saveLoadManager.loadImage(named: storedImages[newIndex].fileName) {
            temporaryImageView.image = loadedImage
        }
        
        view.addSubview(temporaryImageView)
        
        UIView.animate(withDuration: Constants.Animation.defaultDuration) {
            temporaryImageView.frame = self.imageView.frame
        } completion: { _ in
            self.selectedIndex = newIndex
            self.updateUI()
            temporaryImageView.removeFromSuperview()
        }
    }
    
    @objc private func putLike() {
        guard storedImages.indices.contains(selectedIndex) else { return }
        storedImages[selectedIndex].isLiked.toggle()
        updateUI()
        saveLoadManager.saveStoredImages(storedImages)
    }
    
    @objc private func descriptionChanged() {
        guard storedImages.indices.contains(selectedIndex) else { return }
        storedImages[selectedIndex].description = descriptionTextField.text ?? ""
        saveLoadManager.saveStoredImages(storedImages)
    }
    
    @objc private func backTapped() {
        guard !storedImages.isEmpty,
              storedImages.indices.contains(selectedIndex)
        else {
            navigationController?.popViewController(animated: true)
            return
        }
        
        saveLoadManager.saveStoredImages(storedImages)
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func deleteTapped() {
        guard storedImages.indices.contains(selectedIndex) else { return }
        
        let alert = UIAlertController(
            title: "Delete image".localized,
            message: "Are you sure you want to delete this photo?".localized,
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete".localized, style: .destructive) { [weak self] _ in
            self?.deleteCurrentImage()
        })
        
        present(alert, animated: true)
    }
    
    private func deleteCurrentImage() {
        saveLoadManager.deleteStoredImage(at: selectedIndex)
            storedImages = saveLoadManager.loadStoredImages()
            NotificationCenter.default.post(name: .newImageAdded, object: nil)
        
        if storedImages.isEmpty {
            navigationController?.popViewController(animated: true)
        } else {
            if selectedIndex >= storedImages.count {
                selectedIndex = storedImages.count - 1
            }
            updateUI()
        }
    }
    
    @objc private func openFullScreen() {
        guard storedImages.indices.contains(selectedIndex),
              let image = saveLoadManager.loadImage(named: storedImages[selectedIndex].fileName) else { return }
        
        let fullScreen = FullScreenPicsViewController(image: image)
        present(fullScreen, animated: true)
    }
}






