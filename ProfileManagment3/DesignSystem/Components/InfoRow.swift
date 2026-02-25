//
//  InfoRow.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 25/02/2026.
//
import SwiftUI

struct InfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.headline)
                .foregroundColor(ColorTheme.avatar)
            Spacer()
            Text(value)
                .font(.body)
                .foregroundColor(ColorTheme.textPrimary)
        }
    }
}
