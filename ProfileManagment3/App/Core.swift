import Foundation

final class Core {

    enum Route: Hashable {
        case home
        case profile
        case editProfile
    }

    enum Images {
        static let profilePlaceholder = "person.fill"
        static let splashIcon = "pencil"
    }
}
