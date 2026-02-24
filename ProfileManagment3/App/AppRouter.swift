import SwiftUI
import Observation

@MainActor
@Observable
final class AppRouter {

    var path = NavigationPath()

    func go(_ route: Core.Route) {
        path.append(route)
    }

    func back() {
        if !path.isEmpty {
            path.removeLast()
        }
    }

    func setRoot(_ route: Core.Route) {
        path = NavigationPath()
        path.append(route)
    }
}
