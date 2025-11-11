//
//  ThemeChooserView.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

import SwiftUI

struct ThemeChooserView: View {
    @StateObject private var viewModel = ThemeChooserViewModel()

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.store.themes) { theme in
                    NavigationLink(value: theme) {
                        ThemeRowView(theme: theme)
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        deleteButton(for: theme)
                        editButton(for: theme)
                    }
                }
                .onDelete(perform: viewModel.deleteThemes)
            }
            .navigationTitle("Memorize")
            .navigationDestination(for: Theme.self) { theme in
                MemorizeView(viewModel: MemoryGameViewModel(theme: theme))
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    addButton
                }
            }
            .sheet(isPresented: $viewModel.showingThemeEditor) {
                editorSheet
            }
            .alert(
                "Delete Theme",
                isPresented: $viewModel.showingDeleteAlert,
                presenting: viewModel.themeToDelete
            ) { theme in
                deleteAlert(for: theme)
            } message: { theme in
                alertMessage(for: theme)
            }
        }
    }

    // MARK: - Subviews

    private func deleteButton(for theme: Theme) -> some View {
        Button(role: .destructive) {
            viewModel.confirmDelete(theme)
        } label: {
            Label("Delete", systemImage: "trash")
        }
    }

    private func editButton(for theme: Theme) -> some View {
        Button {
            viewModel.startEditing(theme)
        } label: {
            Label("Edit", systemImage: "pencil")
        }
        .tint(.blue)
    }

    private var addButton: some View {
        Button {
            viewModel.addTheme()
        } label: {
            Image(systemName: "plus")
        }
    }

    @ViewBuilder
    private var editorSheet: some View {
        if let theme = viewModel.editingTheme,
            let binding = viewModel.binding(for: theme)
        {
            ThemeEditorView(theme: binding)
        }
    }

    @ViewBuilder
    private func deleteAlert(for theme: Theme) -> some View {
        Button("Delete", role: .destructive) {
            viewModel.deleteTheme()
        }
        Button("Cancel", role: .cancel) {
            viewModel.cancelDelete()
        }
    }

    private func alertMessage(for theme: Theme) -> some View {
        Text(
            "Are you sure you want to delete '\(theme.name)'? This action cannot be undone."
        )
    }
}

#Preview {
    ThemeChooserView()
}
