//
//  Theme+Extention.swift
//  Memorize
//
//  Created by KevinMartinez on 11/10/25.
//

import SwiftUI

extension Theme {
    var swiftUIColor: Color {
        Color(rgba: color)
    }

    var cardCount: Int {
        numberOfPairs * 2
    }

    // Sample emojis for display (first 4-6)
    var emojiSample: String {
        emojis.prefix(6).joined()
    }

    static let builtins: [Theme] = [
        Theme(
            name: "Vehicles",
            emojis: [
                "🚗", "🚕", "🚙", "🚌", "🚎", "🏎️", "🚓", "🚑", "🚒", "🚐", "🛻", "🚚",
            ],
            numberOfPairs: 6,
            color: RGBA(color: .blue)
        ),
        Theme(
            name: "Animals",
            emojis: [
                "🐶", "🐱", "🐭", "🐹", "🐰", "🦊", "🐻", "🐼", "🐨", "🐯", "🦁", "🐮",
            ],
            numberOfPairs: 8,
            color: RGBA(color: .green)
        ),
        Theme(
            name: "Food",
            emojis: ["🍎", "🍌", "🍇", "🍓", "🍒", "🥝", "🍑", "🥭", "🍉", "🍊"],
            numberOfPairs: 5,
            color: RGBA(color: .red)
        ),
        Theme(
            name: "Sports",
            emojis: ["⚽️", "🏀", "🏈", "⚾️", "🎾", "🏐", "🏉", "🎱", "🏓", "🏸"],
            numberOfPairs: 7,
            color: RGBA(color: .yellow)
        ),
        Theme(
            name: "Nature",
            emojis: ["🌸", "🌺", "🌻", "🌷", "🌹", "🌼", "🌲", "🌳", "🌴", "🌵"],
            numberOfPairs: 6,
            color: RGBA(color: .orange)
        ),
        Theme(
            name: "Weather",
            emojis: ["☀️", "🌙", "⭐️", "⛅️", "⛈️", "🌤️", "🌧️", "❄️", "🌈", "⚡️"],
            numberOfPairs: 8,
            color: RGBA(color: .purple)
        ),
    ]
}
