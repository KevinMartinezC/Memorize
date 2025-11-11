//
//  Color+Extention.swift
//  Memorize
//
//  Created by KevinMartinez on 11/10/25.
//
import SwiftUI

extension Color {
    init(rgba: RGBA) {
        self.init(
            .sRGB,
            red: rgba.red,
            green: rgba.green,
            blue: rgba.blue,
            opacity: rgba.alpha
        )
    }
}
