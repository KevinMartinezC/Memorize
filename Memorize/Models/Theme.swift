//
//  Theme.swift
//  Memorize
//
//  Created by KevinMartinez on 9/28/25.
//

import Combine
import Foundation
import SwiftUI

struct Theme: Identifiable, Codable, Hashable {
    var id = UUID()
    var name: String
    var emojis: [String]
    var numberOfPairs: Int
    var color: RGBA

    init(name: String, emojis: [String], numberOfPairs: Int? = nil, color: RGBA)
    {
        self.name = name
        self.emojis = emojis
        self.numberOfPairs = numberOfPairs ?? min(emojis.count, 12)
        self.color = color
    }

    // Ensure numberOfPairs doesn't exceed available emojis
    mutating func adjustNumberOfPairs() {
        numberOfPairs = min(numberOfPairs, max(2, emojis.count))
    }
}


