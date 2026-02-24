import Foundation
import Combine
@MainActor
final class SplashViewModel: ObservableObject {

    private let router: AppRouter

    init(router: AppRouter) {
        self.router = router
    }

    func onAppear() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.router.setRoot(.home)
        }
    }
}
