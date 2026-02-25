//
//  HomeViewModel.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 26/02/2026.
//

import Foundation
import Combine
@MainActor
final class HomeViewModel: ObservableObject {

    private let router: AppRouter

    init(router: AppRouter) {
        self.router = router
    }

    func goToProfile() {
        router.push(.profile)
    }
}
