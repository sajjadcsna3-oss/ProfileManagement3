//
//  FontModifier.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 26/02/2026.
//
import SwiftUI

struct AppFontModifier: ViewModifier{
    let font: Font
    
    func body(content: Content) -> some View {
        content.font(font)
    }
}
