//
//  KeyboardView.swift
//  PicsLibrary
//

import UIKit
import SnapKit

protocol KeyboardDelegate: AnyObject {
    func numberTapped(_ number: Int)
    func deleteTapped()
}

class PinKeyboardView: UIView {
    
    weak var delegate: KeyboardDelegate?
    
    private let buttonsContainer = UIView()
    
    private let buttonTitles = [
        ["1", "2", "3"],
        ["4", "5", "6"],
        ["7", "8", "9"],
        ["", "0", "⌫"]
    ]
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupKeyboard()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupKeyboard() {
        backgroundColor = .clear
        addSubview(buttonsContainer)
        
        buttonsContainer.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        for rowIndex in 0..<buttonTitles.count {
            let rowContainer = UIView()
            buttonsContainer.addSubview(rowContainer)
            
            rowContainer.snp.makeConstraints { make in
                make.left.right.equalToSuperview()
                
                if rowIndex == 0 {
                    make.top.equalToSuperview()
                } else {
                    let previousRow = buttonsContainer.subviews[rowIndex - 1]
                    make.top.equalTo(previousRow.snp.bottom).offset(Constants.Layout.keyboardVerticalSpacing)
                }
                
                if rowIndex == buttonTitles.count - 1 {
                    make.bottom.equalToSuperview()
                }
                
                make.height.equalTo(Constants.Layout.keyboardButtonSize)
            }
            
            let titlesInRow = buttonTitles[rowIndex]
            var lastCreatedButton: PinKeyboardButton?
            
            for buttonIndex in 0..<titlesInRow.count {
                let currentTitle = titlesInRow[buttonIndex]
                
                if currentTitle.isEmpty {
                    let emptySpaceView = UIView()
                    rowContainer.addSubview(emptySpaceView)
                    
                    emptySpaceView.snp.makeConstraints { make in
                        make.top.bottom.equalToSuperview()
                        
                        if let previousButton = lastCreatedButton {
                            make.left.equalTo(previousButton.snp.right).offset(Constants.Layout.keyboardHorizontalSpacing)
                        } else {
                            make.left.equalToSuperview()
                        }
                        
                        make.width.equalTo(Constants.Layout.keyboardButtonSize)
                    }
                    
                    lastCreatedButton = nil
                    continue
                }
                
                let button = PinKeyboardButton()
                
                if currentTitle == "⌫" {
                    button.pinButtonType = .delete
                    button.setTitle(currentTitle, for: .normal)
                    
                    let deleteAction = UIAction { _ in
                        self.delegate?.deleteTapped()
                    }
                    button.addAction(deleteAction, for: .touchUpInside)
                    
                } else {
                    button.pinButtonType = .number
                    button.setTitle(currentTitle, for: .normal)
                    let numberValue = Int(currentTitle) ?? 0
                    
                    let numberAction = UIAction { _ in
                        self.delegate?.numberTapped(numberValue)
                    }
                    button.addAction(numberAction, for: .touchUpInside)
                }
                
                rowContainer.addSubview(button)
                
                button.snp.makeConstraints { make in
                    make.top.bottom.equalToSuperview()
                    
                    if let previousButton = lastCreatedButton {
                        make.left.equalTo(previousButton.snp.right).offset(Constants.Layout.keyboardHorizontalSpacing)
                        make.width.equalTo(previousButton)
                    } else {
                        make.left.equalToSuperview()
                    }
                    
                    if buttonIndex == titlesInRow.count - 1 {
                        make.right.equalToSuperview()
                    }
                    
                    make.width.equalTo(button.snp.height)
                }
                
                lastCreatedButton = button
            }
        }
    }
}
