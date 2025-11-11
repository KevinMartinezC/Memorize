//
//  ThemStore.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

import Combine
import SwiftUI

class ThemeStore: ObservableObject {
    @Published var themes: [Theme] = [] {
        didSet {
            save()
        }
    }

    private let saveKey = "SaveThemes"

    init() {
        load()
    }

    // MARK: - Persistence

    private func save() {
        if let encoded = try? JSONEncoder().encode(themes) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
            let decoded = try? JSONDecoder().decode([Theme].self, from: data)
        {
            themes = decoded
        } else {
            themes = Theme.builtins
        }
    }

    func addTheme() {
        let newTheme = Theme(
            name: "New Theme",
            emojis: ["❓"],
            numberOfPairs: 1,
            color: RGBA(color: .gray)
        )
        themes.insert(newTheme, at: 0)
    }

    func removeThemes(at offsets: IndexSet) {
        themes.remove(atOffsets: offsets)
    }

    // Get a Binding to a specific theme for editing
    func binding(for theme: Theme) -> Binding<Theme>? {
        guard let index = themes.firstIndex(where: { $0.id == theme.id }) else {
            return nil
        }
        //Create a Binding manually with get/set closures
        return Binding(
            get: { self.themes[index] },
            set: { self.themes[index] = $0 }
        )
    }
}
