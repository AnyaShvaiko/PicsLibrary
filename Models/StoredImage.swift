//
//  StoredImage.swift
//  PicsLibrary
//
//  Created by Анна Швайко on 15.01.26.
//

import Foundation

struct StoredImage: Codable {
    let fileName: String          
    var description: String
    var isLiked: Bool
}
