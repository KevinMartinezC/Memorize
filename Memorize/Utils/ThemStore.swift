//
//  ThemStore.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

import Combine
import SwiftUI

class ThemStore: ObservableObject {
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
}
