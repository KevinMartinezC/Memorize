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
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    ThemeChooserView()
}
