//
//  CardModifier.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 26/02/2026.
//

import SwiftUI

struct CardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(ColorTheme.cardBackground)
            .cornerRadius(12)
    }
}
