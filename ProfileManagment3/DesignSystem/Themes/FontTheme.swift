//
//  FontTheme.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 26/02/2026.
//

import SwiftUI

enum FontTheme {
    static func title(weight: Font.Weight = .bold) -> Font {
        .system(size: 16, weight: weight)
    }
    static func body(weight: Font.Weight = .regular) -> Font {
        .system(size: 16, weight: weight)
    }
    static func caption(weight: Font.Weight = .regular) -> Font {
        .system(size: 13, weight:weight)
    }
}
