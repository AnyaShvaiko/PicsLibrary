//
//  Constants.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 3.03.26.
//

import UIKit
import Foundation

enum Constants {
    
    enum Layout {
        static let standardInset: CGFloat = 16
        static let compactInset: CGFloat = 8
        static let sideInset: CGFloat = 16
        
        static let textFieldHeight: CGFloat = 44
        static let textFieldTopOffset: CGFloat = 40
        static let buttonTopOffset: CGFloat = 30
        static let topOffset: CGFloat = 80
        static let backButtonTopOffset: CGFloat = 12
        static let imageViewTopOffset: CGFloat = 40
        static let descriptionTopOffset: CGFloat = 20
        static let viewerImageTopOffset: CGFloat = 80
        static let arrowButtonSideInset: CGFloat = 40
        static let closeButtonOffset: CGFloat = 16
        
        static let saveButtonHeight: CGFloat = 50
        static let saveButtonWidth: CGFloat = 160
        static let saveButtonFontSize: CGFloat = 18
        static let saveButtonShadowOpacity: Float = 0.2
        static let saveButtonShadowOffset = CGSize(width: 0, height: 4)
        static let saveButtonShadowRadius: CGFloat = 8
        
        
        static let buttonSize: CGFloat = 44
        static let cornerRadius: CGFloat = 12
        static let smallCornerRadius: CGFloat = 6
        static let imageViewHeight: CGFloat = 300
        static let cellSpacing: CGFloat = 4
        static let itemsPerRow: CGFloat = 3
        static let heartButtonSize: CGFloat = 50
        static let plusIconSize: CGFloat = 60
        static let arrowButtonSize: CGFloat = 50
        static let closeButtonSize: CGFloat = 44
        
        static let arrowButtonCornerRadius: CGFloat = 16
        static let closeButtonCornerRadius: CGFloat = 22
        
        static let borderWidth: CGFloat = 2
        static let textFieldLeftViewWidth: CGFloat = 12
        
        static let keyboardHorizontalSpacing: CGFloat = 20
        static let keyboardBottomOffset: CGFloat = 20
        
        static let pinCodeLabelFontSize: CGFloat = 40
        static let pinCodeLabelTopOffset: CGFloat = 30
        
        static let keyboardButtonSize: CGFloat = 60
        static let keyboardHeight: CGFloat = 250
        static let keyboardVerticalSpacing: CGFloat = 12
        
        static let titleTopOffset: CGFloat = 40
        static let textFieldSideInset: CGFloat = 20
        static let wideInset: CGFloat = 30
        static let regularInset: CGFloat = 16
    }
    
    enum FontSize {
        static let title: CGFloat = 24
        static let titleSecond: CGFloat = 16
        static let button: CGFloat = 18
        static let plusIcon: CGFloat = 40
        static let arrowButton: CGFloat = 32
        static let keyboardButton: CGFloat = 28
    }
    
    
    enum PinSymbol {
        static let filled = "●"
        static let empty = "○"
        static let emptyPin = "○○○○"
    }
    
    enum ObjectName {
        static let delete = "xmark.circle.fill"
        static let heart = "heart"
        static let heartFill = "heart.fill"
        static let plus = "plus.circle.fill"
        static let close = "xmark.circle.fill"
    }
    
    enum Animation {
        static let defaultDuration: TimeInterval = 0.3
    }
    
    enum UserDefaultsKeys {
        static let isPasswordCreated = "isPasswordCreated"
        static let savedImages = "savedImages"
    }
    
    enum KeychainKeys {
        static let userPassword = "userPassword"
    }
    
    enum FileManager {
        static let imageExtension = ".png"
    }
    
    enum NotificationNames {
        static let newImageAdded = "newImageAdded"
    }
    
    enum Gradient {
        static let defaultOpacity: Float = 0.8
    }
    
    enum Shadow {
        static let opacity: Float = 1
        static let offset = CGSize(width: 5, height: 5)
        static let radius: CGFloat = 10
    }
}
