//
//  FullScreenPicsViewController.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 15.01.26.
//

import UIKit
import SnapKit

class FullScreenPicsViewController: UIViewController {
    
    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .black
        return imageView
    }()
    
    private let closeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: Constants.ObjectName.close), for: .normal)
        button.tintColor = .white
        button.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        button.layer.cornerRadius = Constants.Layout.closeButtonCornerRadius
        return button
    }()
    
    init(image: UIImage) {
        super.init(nibName: nil, bundle: nil)
        imageView.image = image
        modalPresentationStyle = .fullScreen
        modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }
    
    private func configureUI() {
        view.backgroundColor = .black
        view.addSubview(imageView)
        view.addSubview(closeButton)
        
        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        closeButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Constants.Layout.closeButtonOffset)
            make.right.equalToSuperview().offset(-Constants.Layout.closeButtonOffset)
            make.width.height.equalTo(Constants.Layout.closeButtonSize)
        }
        
        let closeAction = UIAction { _ in
            self.dismiss(animated: true)
        }
        closeButton.addAction(closeAction, for: .touchUpInside)
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissFullScreen))
        view.addGestureRecognizer(tap)
    }
    
    @objc private func dismissFullScreen() {
        dismiss(animated: true)
    }
}

