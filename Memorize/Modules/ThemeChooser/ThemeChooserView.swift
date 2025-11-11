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
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            if let index = store.themes.firstIndex(where: {
                                $0.id == theme.id
                            }) {
                                store.themes.remove(at: index)
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }

                        Button {
                            editingTheme = theme
                            showingThemeEditor = true
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }
                        .tint(.blue)
                    }
                }
                .onDelete { indexSet in
                    store.removeThemes(at: indexSet)
                }
            }
            .navigationTitle("Momorize")
            .navigationDestination(for: Theme.self) { theme in
                MemorizeView(viewModel: MemoryGameViewModel(theme: theme))

            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        store.addTheme()
                        // Automatically open editor for new theme
                        editingTheme = store.themes.first
                        showingThemeEditor = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingThemeEditor) {
                if let theme = editingTheme,
                    let binding = store.binding(for: theme)
                {
                    ThemeEditorView(theme: binding)
                }
            }
        }
    }
}

#Preview {
    ThemeChooserView()
}
