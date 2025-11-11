//
//  ThemeChooserView.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

import SwiftUI

struct ThemeChooserView: View {
    @StateObject private var store = ThemeStore()
    @State private var editingTheme: Theme?
    @State private var showingThemeEditor: Bool = false
    @State private var showingDeleteAlert: Bool = false
    @State private var themeToDelete: Theme?

    var body: some View {
        NavigationStack {
            List {
                ForEach(store.themes) { theme in
                    NavigationLink(value: theme) {
                        ThemeRowView(theme: theme)
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            themeToDelete = theme
                            showingDeleteAlert = true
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
                    if let index = indexSet.first,
                        store.themes.indices.contains(index)
                    {
                        themeToDelete = store.themes[index]
                        showingDeleteAlert = true
                    }
                }
            }
            .navigationTitle("Memorize")
            .navigationDestination(for: Theme.self) { theme in
                MemorizeView(viewModel: MemoryGameViewModel(theme: theme))
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        store.addTheme()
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
            .alert(
                "Delete Theme",
                isPresented: $showingDeleteAlert,
                presenting: themeToDelete
            ) { theme in
                Button("Delete", role: .destructive) {
                    deleteTheme(theme)
                }
                Button("Cancel", role: .cancel) {
                    themeToDelete = nil
                }
            } message: { theme in
                Text(
                    "Are you sure you want to delete '\(theme.name)'? This action cannot be undone."
                )
            }
        }
    }

    private func deleteTheme(_ theme: Theme) {
        if let index = store.themes.firstIndex(where: { $0.id == theme.id }) {
            store.themes.remove(at: index)
        }
        themeToDelete = nil
    }
}

#Preview {
    ThemeChooserView()
}
