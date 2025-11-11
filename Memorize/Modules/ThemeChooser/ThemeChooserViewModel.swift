//
//  ThemeChooserViewModel.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

import Combine
import SwiftUI

class ThemeChooserViewModel: ObservableObject {
    @Published var store = ThemeStore()

    @Published var editingTheme: Theme?
    @Published var showingThemeEditor = false
    @Published var showingDeleteAlert = false
    @Published var themeToDelete: Theme?

    // MARK: - Intents

    func addTheme() {
        store.addTheme()
        // Automatically open editor for new theme
        editingTheme = store.themes.first
        showingThemeEditor = true
    }

    func startEditing(_ theme: Theme) {
        editingTheme = theme
        showingThemeEditor = true
    }

    func confirmDelete(_ theme: Theme) {
        themeToDelete = theme
        showingDeleteAlert = true
    }

    func deleteTheme() {
        guard let theme = themeToDelete,
            let index = store.themes.firstIndex(where: { $0.id == theme.id })
        else { return }

        store.themes.remove(at: index)
        themeToDelete = nil
    }

    func cancelDelete() {
        themeToDelete = nil
    }

    func deleteThemes(at indexSet: IndexSet) {
        if let index = indexSet.first,
            store.themes.indices.contains(index)
        {
            confirmDelete(store.themes[index])
        }
    }

    // Helper to get binding for editing
    func binding(for theme: Theme) -> Binding<Theme>? {
        store.binding(for: theme)
    }
}
