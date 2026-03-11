//
//  AddCell.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 15.01.26.
//

import UIKit
import SnapKit

final class AddCell: UICollectionViewCell {
    
    static var identifier: String { "\(Self.self)" }
    
    private let plusLabel: UILabel = {
        let label = UILabel()
        label.text = "+"
        label.font = .systemFont(ofSize: Constants.FontSize.plusIcon, weight: .bold)
        label.textAlignment = .center
        label.textColor = .systemBlue
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented") }
    
    
    private func configureUI() {
        
        contentView.backgroundColor = UIColor.systemGray5
        contentView.layer.cornerRadius = 0
        contentView.addSubview(plusLabel)
        plusLabel.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
    }
    
}
