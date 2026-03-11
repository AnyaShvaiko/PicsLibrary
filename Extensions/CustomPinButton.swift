//
//  CustomPinButton.swift
//  PicsLibrary
//

import UIKit

final class PinKeyboardButton: UIButton {
    
    enum PinButtonType {
        case number
        case delete
    }
    
    var pinButtonType: PinButtonType = .number {
        didSet {
            configureUI()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureUI() {
        setTitleColor(.white, for: .normal)
        titleLabel?.font = .systemFont(ofSize: Constants.FontSize.keyboardButton, weight: .medium)
        clipsToBounds = true
        backgroundColor = UIColor.darkGray.withAlphaComponent(0.3)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
    }
}
