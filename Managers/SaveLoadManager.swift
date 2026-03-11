//
//  SaveLoadManager.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 14.01.26.
//

import Foundation
import UIKit

enum Keys: String {
    case isPasswordCreated
    case savedImages
}

final class SaveLoadManager {
    
    private let defaults = UserDefaults.standard
    private let imagesKey = Constants.UserDefaultsKeys.savedImages
    
    func savePassword(_ value: Bool, for key: Keys) {
        defaults.set(value, forKey: Keys.isPasswordCreated.rawValue)
    }
    
    func loadPassword(for key: Keys) -> Bool {
        return defaults.bool(forKey: Keys.isPasswordCreated.rawValue)
    }
    
    
    func saveStoredImages(_ images: [StoredImage]) {
        let data = try? JSONEncoder().encode(images)
        defaults.set(data, forKey: imagesKey)
    }
    
    func loadStoredImages() -> [StoredImage] {
        guard
            let data = defaults.data(forKey: imagesKey),
            let images = try? JSONDecoder().decode([StoredImage].self, from: data)
        else {
            return []
        }
        return images
    }
    
    func saveImageToFile(_ image: UIImage) -> String? {
        
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return nil }
        
        let fileName = UUID().uuidString + Constants.FileManager.imageExtension
        let fileURL = directory.appendingPathComponent(fileName)
        
        guard let data = image.pngData() else { return nil }
        
        do {
            try data.write(to: fileURL)
            return fileName
        } catch {
            print("Error: failed to save the image: \(error)")
            return nil
        }
    }
    
    func loadImage(named name: String) -> UIImage? {
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return nil }
        
        let fileURL = directory.appendingPathComponent(name)
        return UIImage(contentsOfFile: fileURL.path)
    }

    func deleteStoredImage(at index: Int) {
        var images = loadStoredImages()
        guard index < images.count else { return }
        
        let fileName = images[index].fileName
        deleteImageFile(fileName: fileName)
        
        images.remove(at: index)
        saveStoredImages(images)
    }
    
    private func deleteImageFile(fileName: String) {
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return }
        
        let fileURL = directory.appendingPathComponent(fileName)
        
        do {
            try FileManager.default.removeItem(at: fileURL)
            print("File deleted: \(fileName)")
        } catch {
            print("Error: failed to delete the file: \(error)")
        }
    }
}
    
    
    
    
    
