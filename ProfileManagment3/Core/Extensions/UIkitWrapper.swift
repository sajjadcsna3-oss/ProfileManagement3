//
//  UIkitWrapper.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 25/02/2026.
//

import SwiftUI
import UIKit

struct UIKitWrapper: UIViewControllerRepresentable {

    let controller: UIViewController

    func makeUIViewController(context: Context) -> UIViewController {
        controller
    }

    func updateUIViewController(
        _ uiViewController: UIViewController,
        context: Context
    ) {

    }
}
