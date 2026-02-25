//
//  View+Extensions.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 25/02/2026.
//

import UIKit
import SwiftUI

extension UIApplication {
    var rootViewController: UIViewController? {
        connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }?
            .rootViewController
    }
}
extension View {
    func cardStyle() -> some View {
        modifier(CardModifier())
    }
    func appShadow() -> some View {
        modifier(ShadowModifier())
    }
    func AppFont(_ font: Font) -> some View {
        self.modifier(AppFontModifier(font: font))
    }
}
