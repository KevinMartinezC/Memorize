//
//  ThemeEditorView.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

import SwiftUI

struct ThemeEditorView: View {
    @Binding var theme: Theme
    @Environment(\.dismiss) private var dismiss

    @State private var emojisToAdd = ""

    var body: some View {
        NavigationStack {
            Form {
                nameSection
                emojisSection
                cardCountSection
                colorSection
            }
            .navigationTitle("Edit Theme")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        theme.adjustNumberOfPairs()
                        dismiss()
                    }
                }
            }
        }
    }

    private var nameSection: some View {
        Section("Name") {
            TextField("Theme Name", text: $theme.name)
        }
    }

    private var emojisSection: some View {
        Section {
            TextField("Add Emojis", text: $emojisToAdd)
                .onChange(of: emojisToAdd) { _, newValue in
                    addEmojis(newValue)
                }

            EmojiGridView(emojis: $theme.emojis)
        } header: {
            Text("Emojis")
        } footer: {
            Text("Tap emoji to remove (minimum 2 required)")
        }
    }

    private var cardCountSection: some View {
        Section("Card Count") {
            Stepper(
                "\(theme.numberOfPairs) pairs (\(theme.cardCount) cards)",
                value: $theme.numberOfPairs,
                in: 2...max(2, theme.emojis.count)
            )
        }
    }

    private var colorSection: some View {
        Section("Color") {
            ColorPicker(
                "Theme Color",
                selection: Binding(
                    get: { theme.swiftUIColor },
                    set: { theme.color = RGBA(color: $0) }
                )
            )
        }
    }

    private func addEmojis(_ string: String) {
        let newEmojis = string.filter { $0.isEmoji }
        for emoji in newEmojis {
            let emojiString = String(emoji)
            if !theme.emojis.contains(emojiString) {
                theme.emojis.append(emojiString)
            }
        }
        emojisToAdd = ""
    }
}

// MARK: - Emoji Grid View

struct EmojiGridView: View {
    @Binding var emojis: [String]

    let columns = [
        GridItem(.adaptive(minimum: 40))
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 8) {
            ForEach(emojis, id: \.self) { emoji in
                Text(emoji)
                    .font(.largeTitle)
                    .onTapGesture {
                        if emojis.count > 2 {
                            emojis.removeAll { $0 == emoji }
                        }
                    }
            }
        }
        .padding(.vertical, 8)
    }
}

// MARK: - Character Extension for Emoji Detection

extension Character {
    var isEmoji: Bool {
        if let firstScalar = unicodeScalars.first,
            firstScalar.properties.isEmoji
        {
            return (firstScalar.value >= 0x238d || unicodeScalars.count > 1)
        } else {
            return false
        }
    }
}

#Preview {
    ThemeEditorView(theme: .constant(Theme.builtins[0]))
}
