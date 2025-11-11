//
//  Character.+Extention.swift
//  Memorize
//
//  Created by KevinMartinez on 11/11/25.
//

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
