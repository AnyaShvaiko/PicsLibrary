//
//  ViewController.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 14.01.26.
//
import UIKit
import SnapKit
import KeychainSwift

class CreatePasswordViewController: UIViewController {
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Create password".localized
        label.font = .systemFont(ofSize: Constants.FontSize.title, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()
    
    private let firstPinLabel: UILabel = {
        let label = UILabel()
        label.text = "Enter PIN:".localized
        label.font = .systemFont(ofSize: Constants.FontSize.titleSecond)
        label.textColor = .white
        return label
    }()
    
    private let pinCodeLabel: UILabel = {
        let label = UILabel()
        label.text = Constants.PinSymbol.emptyPin
        label.font = .systemFont(ofSize: Constants.Layout.pinCodeLabelFontSize, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.backgroundColor = UIColor.darkGray.withAlphaComponent(0.3)
        label.layer.cornerRadius = Constants.Layout.cornerRadius
        label.layer.masksToBounds = true
        return label
    }()
    
    private let confirmPinLabel: UILabel = {
        let label = UILabel()
        label.text = "Confirm PIN:".localized
        label.font = .systemFont(ofSize: Constants.FontSize.titleSecond)
        label.textColor = .white
        return label
    }()
    
    private let confirmPinCodeLabel: UILabel = {
        let label = UILabel()
        label.text = Constants.PinSymbol.emptyPin
        label.font = .systemFont(ofSize: Constants.Layout.pinCodeLabelFontSize, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.backgroundColor = UIColor.darkGray.withAlphaComponent(0.3)
        label.layer.cornerRadius = Constants.Layout.cornerRadius
        label.layer.masksToBounds = true
        return label
    }()
    
    private let saveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Save".localized, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: Constants.Layout.saveButtonFontSize, weight: .bold)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = Constants.Layout.cornerRadius
        button.addButtonShadow()
        return button
    }()
    
    private let keyboardView = PinKeyboardView()
    private let keychain = KeychainSwift()
    private var pinCode = ""
    private var confirmPinCode = ""
    private var isFirstInput = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
        keyboardView.delegate = self
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        view.addGradient(style: .vertical)
    }
    
    private func configureUI() {
        view.backgroundColor = .white
        
        view.addSubview(titleLabel)
        view.addSubview(firstPinLabel)
        view.addSubview(pinCodeLabel)
        view.addSubview(confirmPinLabel)
        view.addSubview(confirmPinCodeLabel)
        view.addSubview(saveButton)
        view.addSubview(keyboardView)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Constants.Layout.titleTopOffset)
            make.centerX.equalToSuperview()
        }
        
        firstPinLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(Constants.Layout.pinCodeLabelTopOffset)
            make.left.equalToSuperview().offset(Constants.Layout.textFieldSideInset)
        }
        
        pinCodeLabel.snp.makeConstraints { make in
            make.top.equalTo(firstPinLabel.snp.bottom).offset(Constants.Layout.compactInset)
            make.left.right.equalToSuperview().inset(Constants.Layout.textFieldSideInset)
            make.height.equalTo(Constants.Layout.saveButtonHeight)
        }
        
        confirmPinLabel.snp.makeConstraints { make in
            make.top.equalTo(pinCodeLabel.snp.bottom).offset(Constants.Layout.regularInset)
            make.left.equalToSuperview().offset(Constants.Layout.textFieldSideInset)
        }
        
        confirmPinCodeLabel.snp.makeConstraints { make in
            make.top.equalTo(confirmPinLabel.snp.bottom).offset(Constants.Layout.compactInset)
            make.left.right.equalToSuperview().inset(Constants.Layout.textFieldSideInset)
            make.height.equalTo(Constants.Layout.saveButtonHeight)
        }
        
        saveButton.snp.makeConstraints { make in
            make.top.equalTo(confirmPinCodeLabel.snp.bottom).offset(Constants.Layout.wideInset)
            make.centerX.equalToSuperview()
            make.width.equalTo(Constants.Layout.saveButtonWidth)
            make.height.equalTo(Constants.Layout.saveButtonHeight)
        }
        
        keyboardView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalTo(saveButton.snp.bottom).offset(Constants.Layout.regularInset)
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-Constants.Layout.compactInset)
        }
        
        let saveButtonAction = UIAction { _ in
            self.saveButtonPressed()
        }
        saveButton.addAction(saveButtonAction, for: .touchUpInside)
    }
    
    private func saveButtonPressed() {
        if pinCode.count == 4 && confirmPinCode.count == 4 {
            if pinCode == confirmPinCode {
                keychain.set(pinCode, forKey: Constants.KeychainKeys.userPassword)
                let mainController = MainPicsViewController()
                navigationController?.setViewControllers([mainController], animated: true)
            } else {
                showError("PINs don't match".localized)
                resetInput()
            }
        }
    }
    
    private func resetInput() {
        pinCode = ""
        confirmPinCode = ""
        isFirstInput = true
        updatePinDisplay()
        updateConfirmPinDisplay()
    }
    
    private func updatePinDisplay() {
        let filledSymbols = String(repeating: Constants.PinSymbol.filled, count: pinCode.count)
        let emptySymbols = String(repeating: Constants.PinSymbol.empty, count: 4 - pinCode.count)
        pinCodeLabel.text = filledSymbols + emptySymbols
    }
    
    private func updateConfirmPinDisplay() {
        let filledSymbols = String(repeating: Constants.PinSymbol.filled, count: confirmPinCode.count)
        let emptySymbols = String(repeating: Constants.PinSymbol.empty, count: 4 - confirmPinCode.count)
        confirmPinCodeLabel.text = filledSymbols + emptySymbols
    }
    
    private func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Error".localized,
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK".localized, style: .default))
        present(alert, animated: true)
    }
}

extension CreatePasswordViewController: KeyboardDelegate {
    func numberTapped(_ number: Int) {
        if isFirstInput {
            if pinCode.count < 4 {
                pinCode += "\(number)"
                updatePinDisplay()
                
                if pinCode.count == 4 {
                    isFirstInput = false
                }
            }
        } else {
            if confirmPinCode.count < 4 {
                confirmPinCode += "\(number)"
                updateConfirmPinDisplay()
                
                if confirmPinCode.count == 4 {
                    saveButtonPressed()
                }
            }
        }
    }
    
    func deleteTapped() {
        if isFirstInput {
            if !pinCode.isEmpty {
                pinCode.removeLast()
                updatePinDisplay()
            }
        } else {
            if !confirmPinCode.isEmpty {
                confirmPinCode.removeLast()
                updateConfirmPinDisplay()
            } else {
                isFirstInput = true
                if !pinCode.isEmpty {
                    pinCode.removeLast()
                    updatePinDisplay()
                }
            }
        }
    }
}
