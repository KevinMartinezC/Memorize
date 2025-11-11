//
//  ThemeRowView.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

import SwiftUI

struct ThemeRowView: View {
    let theme: Theme

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(theme.name)
                    .font(.headline)
                    .foregroundStyle(theme.swiftUIColor)

                Spacer()

                Text("\(theme.cardCount) cards")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text(theme.emojiSample)
                .font(.title2)
                .lineLimit(1)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    List {
        ThemeRowView(theme: Theme.builtins[0])
        ThemeRowView(theme: Theme.builtins[1])
        ThemeRowView(theme: Theme.builtins[2])
    }
}
