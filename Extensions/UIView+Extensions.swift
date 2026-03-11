//
//  UIView+Extensions.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 14.01.26.
//

import UIKit

extension UIView {
    
    enum GradientStyle {
        case vertical
        case diagonal
        case addSoft
        case viewerBright
        case viewerSoft
        case mainWarm
    }
    
    func addGradient(style: GradientStyle) {
        let gradient = CAGradientLayer()
        gradient.frame = bounds
        gradient.cornerRadius = layer.cornerRadius
        gradient.opacity = Constants.Gradient.defaultOpacity
        
        switch style {
            
        case .vertical:
            gradient.colors = [
                UIColor.systemMint.cgColor,
                UIColor.systemBlue.cgColor,
                UIColor.purple.cgColor,
                UIColor.systemPink.cgColor
            ]
            gradient.startPoint = CGPoint(x: 0, y: 0)
            gradient.endPoint = CGPoint(x: 0, y: 1)
            
        case .diagonal:
            gradient.colors = [
                UIColor.systemMint.cgColor,
                UIColor.systemBlue.cgColor,
                UIColor.purple.cgColor,
                UIColor.systemPink.cgColor
            ]
            gradient.startPoint = CGPoint(x: 0, y: 0)
            gradient.endPoint = CGPoint(x: 1, y: 1)
            
        case .addSoft:
            gradient.colors = [
                UIColor(red: 0.95, green: 0.95, blue: 1.0, alpha: 1).cgColor,
                UIColor(red: 0.90, green: 0.92, blue: 1.0, alpha: 1).cgColor,
                UIColor(red: 0.85, green: 0.90, blue: 1.0, alpha: 1).cgColor
            ]
            gradient.startPoint = CGPoint(x: 0, y: 0)
            gradient.endPoint = CGPoint(x: 0, y: 1)
            
        case .viewerBright:
            gradient.colors = [
                UIColor(red: 1.0, green: 0.6, blue: 0.7, alpha: 1).cgColor,
                UIColor(red: 0.9, green: 0.5, blue: 0.9, alpha: 1).cgColor,
                UIColor(red: 0.7, green: 0.5, blue: 1.0, alpha: 1).cgColor
            ]
            gradient.startPoint = CGPoint(x: 0, y: 0)
            gradient.endPoint = CGPoint(x: 1, y: 1)
            
        case .viewerSoft:
            
            gradient.colors = [
                UIColor(red: 0.95, green: 0.85, blue: 1.0, alpha: 1).cgColor,
                UIColor(red: 0.85, green: 0.9, blue: 1.0, alpha: 1).cgColor,
                UIColor(red: 0.9, green: 0.8, blue: 1.0, alpha: 1).cgColor
            ]
            gradient.startPoint = CGPoint(x: 0, y: 0)
            gradient.endPoint = CGPoint(x: 0, y: 1)
            
        case .mainWarm:
            gradient.colors = [
                UIColor(red: 0.92, green: 0.95, blue: 1.0, alpha: 1).cgColor,
                UIColor(red: 0.87, green: 0.92, blue: 1.0, alpha: 1).cgColor,
                UIColor(red: 0.95, green: 0.92, blue: 1.0, alpha: 1).cgColor
            ]
            gradient.startPoint = CGPoint(x: 0, y: 0)
            gradient.endPoint = CGPoint(x: 1, y: 1)
        }
        
        layer.insertSublayer(gradient, at: 0)
    }
    
    
    func dropShadow(){
        layer.masksToBounds = false
        layer.shadowColor = UIColor.systemPink.cgColor
        layer.shadowOpacity = Constants.Shadow.opacity
        layer.shadowOffset = Constants.Shadow.offset
        layer.shadowRadius = Constants.Shadow.radius
    }
    
    func addButtonShadow() {
            layer.masksToBounds = false
            layer.shadowColor = UIColor.black.cgColor
            layer.shadowOpacity = Constants.Layout.saveButtonShadowOpacity
            layer.shadowOffset = Constants.Layout.saveButtonShadowOffset
            layer.shadowRadius = Constants.Layout.saveButtonShadowRadius
        }
}
