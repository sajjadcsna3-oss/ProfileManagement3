//
//  ShadowModifier.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 26/02/2026.
//
import SwiftUI

struct ShadowModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(color: .black.opacity(0.1),
                    radius: 4,
                    x: 0,
                    y: 2)
    }
}

