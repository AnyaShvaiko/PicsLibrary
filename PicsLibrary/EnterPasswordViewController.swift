//
//  EnterPasswordViewController.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 14.01.26.
//

import UIKit
import SnapKit
import KeychainSwift

class EnterPasswordViewController: UIViewController {
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Enter password".localized
        label.font = .systemFont(ofSize: Constants.FontSize.title, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()
    
    private let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Password".localized
        textField.borderStyle = .none
        textField.backgroundColor = .white
        textField.layer.borderColor = UIColor.systemPink.cgColor
        textField.layer.borderWidth = Constants.Layout.borderWidth
        textField.layer.cornerRadius = Constants.Layout.cornerRadius
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: Constants.Layout.textFieldLeftViewWidth, height: 0))
        textField.leftViewMode = .always
        textField.isSecureTextEntry = true
        return textField
    }()
    
    private let enterButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Enter".localized, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: Constants.Layout.saveButtonFontSize, weight: .bold)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = Constants.Layout.cornerRadius
        button.addButtonShadow()
        return button
    }()
    
    private let keychain = KeychainSwift()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view.addGradient(style: .diagonal)
        titleLabel.dropShadow()
    }
    
    private func configureUI() {
        view.backgroundColor = .white
        
        view.addSubview(titleLabel)
        view.addSubview(passwordTextField)
        view.addSubview(enterButton)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Constants.Layout.titleTopOffset)
            make.centerX.equalToSuperview()
        }
        
        passwordTextField.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(Constants.Layout.textFieldTopOffset)
            make.left.right.equalToSuperview().inset(Constants.Layout.textFieldSideInset)
            make.height.equalTo(Constants.Layout.textFieldHeight)
        }
        
        enterButton.snp.makeConstraints { make in
            make.top.equalTo(passwordTextField.snp.bottom).offset(Constants.Layout.buttonTopOffset)
            make.centerX.equalToSuperview()
            make.width.equalTo(Constants.Layout.saveButtonWidth)
            make.height.equalTo(Constants.Layout.saveButtonHeight)
        }
        
        let enterAction = UIAction { _ in
            self.enterButtonPressed()
        }
        enterButton.addAction(enterAction, for: .touchUpInside)
    }
    
    private func enterButtonPressed() {
        guard let enteredPassword = passwordTextField.text,
              !enteredPassword.isEmpty
        else {
            showError(message: "Please enter your password".localized)
            return
        }
        
        guard let savedPassword = keychain.get("userPassword".localized) else {
            showError(message: "No password set".localized)
            return
        }
        
        if enteredPassword == savedPassword {
            let mainController = MainPicsViewController()
            navigationController?.setViewControllers([mainController], animated: true)
        } else {
            showError(message: "Incorrect password".localized)
        }
    }
    
    private func showError(message: String) {
        let alert = UIAlertController(title: "Error".localized, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK".localized, style: .default))
        present(alert, animated: true)
    }
}

