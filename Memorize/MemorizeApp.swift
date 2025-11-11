//
//  MemorizeApp.swift
//  Memorize
//
//  Created by KevinMartinez on 9/25/25.
//

import SwiftUI

@main
struct MemorizeApp: App {
    var body: some Scene {
        WindowGroup {
            MemorizeView(
                viewModel: MemoryGameViewModel(
                    theme: Theme.builtins[0]
                )
            )
        }
    }
}
