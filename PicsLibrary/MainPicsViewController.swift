//
//  MainPicsViewController.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 14.01.26.
//

import UIKit
import SnapKit

class MainPicsViewController: UIViewController {
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "My Pictures".localized
        label.font = .systemFont(ofSize: Constants.FontSize.title, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(ImageCell.self, forCellWithReuseIdentifier: ImageCell.identifier)
        collectionView.register(AddCell.self, forCellWithReuseIdentifier: AddCell.identifier)
        return collectionView
    }()
    
    private var storedImages: [StoredImage] = []
    private let saveLoadManager = SaveLoadManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
        loadImages()
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(updateAfterAdding),
                                               name: .newImageAdded,
                                               object: nil)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view.addGradient(style: .mainWarm)
    }
    
    private func configureUI() {
        view.backgroundColor = .white
        
        view.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Constants.Layout.titleTopOffset)
            make.centerX.equalToSuperview()
        }
        
        view.addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(Constants.Layout.regularInset)
            make.left.right.bottom.equalToSuperview().inset(Constants.Layout.sideInset)
        }
    }
    
    @objc private func updateAfterAdding() {
        loadImages()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    private func loadImages() {
        storedImages = saveLoadManager.loadStoredImages()
        collectionView.reloadData()
    }
}


extension MainPicsViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return storedImages.count + 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.item == 0 {
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: AddCell.identifier, for: indexPath) as! AddCell
            return cell
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ImageCell.identifier, for: indexPath) as! ImageCell
            let storedImage = storedImages[indexPath.item - 1]
            if let image = saveLoadManager.loadImage(named: storedImage.fileName) {
                cell.configure(with: image)
            }
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        Constants.Layout.cellSpacing
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        Constants.Layout.cellSpacing
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
           let totalSpacing = Constants.Layout.cellSpacing * 2 
            let width = (collectionView.frame.width - totalSpacing) / Constants.Layout.itemsPerRow
            return CGSize(width: width, height: width)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.item == 0 {
            let addViewController = AddPicsViewController()
            navigationController?.pushViewController(addViewController, animated: true)
            return
        }
        
        let viewerViewController = ViewerPicsViewController()
        viewerViewController.storedImages = storedImages
        viewerViewController.selectedIndex = indexPath.item - 1
        navigationController?.pushViewController(viewerViewController, animated: true)
    }
}

