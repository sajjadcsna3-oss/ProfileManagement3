//
//  AvatarView.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 25/02/2026.
//

import SwiftUI

struct AvatarView: View {
    let image: UIImage?
    let size: CGFloat

    var body: some View {
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .overlay(
                        Image(systemName: "person.fill")
                            .foregroundColor(ColorTheme.avatar)
                    )
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
    }
}
