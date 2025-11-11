//
//  ThemeChooserView.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

import SwiftUI

struct ThemeChooserView: View {
    @StateObject private var store = ThemStore()
    @State private var editingTheme: Theme?
    @State private var showingThemeEditor: Bool = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(store.themes) { theme in
                    NavigationLink(value: theme) {
                        ThemeRowView(theme: theme)
                    }
                }
            }
            .navigationTitle("Momorize")
            .navigationDestination(for: Theme.self) { theme in
                MemorizeView(viewModel: MemoryGameViewModel(theme: theme))

            }
        }
    }
}

#Preview {
    ThemeChooserView()
}
