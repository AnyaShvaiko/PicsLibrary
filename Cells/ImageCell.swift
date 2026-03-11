//
//  ImageCell.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 15.01.26.
//

import UIKit
import SnapKit

final class ImageCell: UICollectionViewCell {
    
    static var identifier: String { "\(Self.self)" }
    
    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.backgroundColor = .lightGray
        return imageView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented") }
    
    
    private func configureUI() {
        
        contentView.addSubview(imageView)
        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        contentView.layer.cornerRadius = 0
        contentView.layer.masksToBounds = true
        
    }
    
    func configure(with image: UIImage) {
        imageView.image = image
    }
}

