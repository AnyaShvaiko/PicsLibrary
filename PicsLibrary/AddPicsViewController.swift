//
//  AddPicsViewController.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 15.01.26.
//

import UIKit
import SnapKit

class AddPicsViewController: UIViewController {
    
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
    
    private let heartButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: Constants.ObjectName.heart), for: .normal)
        button.tintColor = .red
        return button
    }()
    
    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.backgroundColor = .systemGray5
        imageView.contentMode = .scaleAspectFit
        imageView.isUserInteractionEnabled = true
        imageView.layer.cornerRadius = Constants.Layout.cornerRadius
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private let plusImageView: UIImageView = {
        let plusImageView = UIImageView()
        plusImageView.image = UIImage(systemName: Constants.ObjectName.plus)
        plusImageView.tintColor = .white
        plusImageView.contentMode = .scaleAspectFit
        plusImageView.isUserInteractionEnabled = true
        return plusImageView
    }()
    
    private let descriptionTextField: UITextField = {
        let descriptionTextField = UITextField()
        descriptionTextField.placeholder = "Enter description...".localized
        descriptionTextField.borderStyle = .none
        descriptionTextField.textAlignment = .center
        descriptionTextField.backgroundColor = .systemGray6
        descriptionTextField.layer.borderColor = UIColor.systemBlue.cgColor
        descriptionTextField.layer.borderWidth = Constants.Layout.borderWidth
        descriptionTextField.layer.cornerRadius = Constants.Layout.cornerRadius
        descriptionTextField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: Constants.Layout.textFieldLeftViewWidth, height: 0))
        descriptionTextField.leftViewMode = .always
        return descriptionTextField
    }()
    
    private let saveLoadManager = SaveLoadManager()
    private var selectedImage: UIImage?
    private var isLiked = false
    private var imageSaved = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view.addGradient(style: .addSoft)
    }
    
    private func configureUI() {
        
        view.backgroundColor = .white
        title = "Add photo".localized
        
        view.addSubview(backButton)
        view.addSubview(deleteButton)
        view.addSubview(heartButton)
        view.addSubview(imageView)
        imageView.addSubview(plusImageView)
        view.addSubview(descriptionTextField)
        
        backButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Constants.Layout.backButtonTopOffset)
            make.left.equalToSuperview().offset(Constants.Layout.sideInset)
        }
        
        deleteButton.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.right.equalToSuperview().offset(-Constants.Layout.sideInset)
            make.width.height.equalTo(Constants.Layout.buttonSize)
        }
        
        heartButton.snp.makeConstraints { make in
            make.centerY.equalTo(backButton)
            make.centerX.equalToSuperview()
            make.width.height.equalTo(Constants.Layout.buttonSize)
        }
        
        imageView.snp.makeConstraints { make in
            make.top.equalTo(backButton.snp.bottom).offset(Constants.Layout.imageViewTopOffset)
            make.left.right.equalToSuperview().inset(Constants.Layout.sideInset)
            make.height.equalTo(Constants.Layout.imageViewHeight)
        }
        
        plusImageView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.height.equalTo(Constants.Layout.plusIconSize)
        }
        
        descriptionTextField.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(Constants.Layout.descriptionTopOffset)
            make.left.right.equalToSuperview().inset(Constants.Layout.sideInset)
            make.height.equalTo(Constants.Layout.textFieldHeight)
        }
        
        let backButtonAction = UIAction { _ in
            self.backTapped()
        }
        backButton.addAction(backButtonAction, for: .touchUpInside)
        
        let deleteButtonAction = UIAction { _ in
            self.deleteTapped()
        }
        deleteButton.addAction(deleteButtonAction, for: .touchUpInside)
        
        let heartButtonAction = UIAction { _ in
            self.heartTapped()
        }
        heartButton.addAction(heartButtonAction, for: .touchUpInside)
        
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(addPhotoTapped))
        plusImageView.addGestureRecognizer(tap)
    }
    
    @objc private func backTapped() {
        if selectedImage != nil && !imageSaved {
            saveSelectedImage()
        }
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func deleteTapped() {
        guard selectedImage != nil else {
            navigationController?.popViewController(animated: true)
            return
        }
        
        let alert = UIAlertController(
            title: "Delete image".localized,
            message: "Are you sure you want to delete this photo?".localized,
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete".localized, style: .destructive) { [weak self] _ in
            self?.selectedImage = nil
            self?.imageView.image = nil
            self?.imageView.backgroundColor = .systemGray5 
            self?.plusImageView.isHidden = false
            self?.descriptionTextField.text = ""
            self?.isLiked = false
            self?.heartButton.setImage(UIImage(systemName: Constants.ObjectName.heart), for: .normal)
        })
        
        present(alert, animated: true)
    }
    
    @objc private func heartTapped() {
        isLiked.toggle()
        let imageName = isLiked ? Constants.ObjectName.heartFill : Constants.ObjectName.heart
        heartButton.setImage(UIImage(systemName: imageName), for: .normal)
    }
    
    @objc private func addPhotoTapped() {
        let alert = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        
        let cameraAction = UIAlertAction(title: "Camera".localized, style: .default) { [weak self] _ in
            self?.openCamera()
        }
        
        let galleryAction = UIAlertAction(title: "Photo Library".localized, style: .default) { [weak self] _ in
            self?.openGallery()
        }
        
        let cancelAction = UIAlertAction(title: "Cancel".localized, style: .cancel)
        
        alert.addAction(cameraAction)
        alert.addAction(galleryAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }
    
    private func openCamera() {
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            showAlert(message: "Camera is not available".localized)
            return
        }
        
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = self
        present(picker, animated: true)
    }
    
    private func openGallery() {
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.delegate = self
        present(picker, animated: true)
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Error".localized, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK".localized, style: .default))
        present(alert, animated: true)
    }
    
    private func saveSelectedImage() {
        guard let image = selectedImage else { return }
        
        guard let fileName = saveLoadManager.saveImageToFile(image) else { return }
        
        let newStoredImage = StoredImage(
            fileName: fileName,
            description: descriptionTextField.text ?? "",
            isLiked: isLiked
        )
        
        var allImages = saveLoadManager.loadStoredImages()
        allImages.append(newStoredImage)
        saveLoadManager.saveStoredImages(allImages)
        
        imageSaved = true
        NotificationCenter.default.post(name: .newImageAdded, object: nil)
    }
}

extension AddPicsViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        picker.dismiss(animated: true)
        
        
        guard let image = info[.originalImage] as? UIImage else { return }
        
        selectedImage = image
        imageView.image = image
        imageView.backgroundColor = .clear 
        plusImageView.isHidden = true
        imageSaved = false
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}
