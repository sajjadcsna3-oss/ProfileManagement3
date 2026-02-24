import Foundation

@MainActor
final class HomeViewModel {

    private let router: AppRouter

    init(router: AppRouter) {
        self.router = router
    }

    func goToProfile() {
        router.go(.profile)
    }
}
