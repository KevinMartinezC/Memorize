import Combine
//
//  MemoryGameViewModel.swift
//  Memorize
//
//  Created by KevinMartinez on 9/28/25.
//
import SwiftUI

class MemoryGameViewModel: ObservableObject {
    typealias Card = MemoryGame<String>.Card

    @Published private(set) var game: MemoryGame<String>
    private(set) var theme: Theme

    init(
        theme: Theme
    ) {
        self.theme = theme
        self.game = MemoryGameViewModel.createMemoryGame(theme: theme)
    }

    // MARK: - Actions

    func choose(_ card: Card) {
        game.choose(card)
    }

    func newGame() {
        game = MemoryGameViewModel.createMemoryGame(theme: theme)
    }

    var themColor: Color {
        theme.swiftUIColor
    }

    var themeName: String {
        theme.name
    }

    var score: Int {
        game.score
    }

    var cards: [Card] {
        game.cards
    }

    private static func createMemoryGame(theme: Theme) -> MemoryGame<String> {
        let emojis = theme.emojis.shuffled()
        let numberOfPairs = min(theme.numberOfPairs, emojis.count)

        return MemoryGame(numberOfPairsOfCards: numberOfPairs) { pairIndex in
            if emojis.indices.contains(pairIndex) {
                return emojis[pairIndex]
            } else {
                return "⁇"
            }
        }
    }
}

//    static func make() -> MemoryGameViewModel {
//        let theme = Theme.random()
//        return .init(
//            theme: theme,
//            game: MemoryGameViewModel.createMemoryGame(theme: theme)
//        )
//    }
