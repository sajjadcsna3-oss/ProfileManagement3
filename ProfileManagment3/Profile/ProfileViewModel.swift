import UIKit
import Observation

@MainActor
@Observable
final class ProfileViewModel {

    var fullName: String = ""
    var email: String = ""
    var phone: String = ""
    var image: UIImage?

    private let persistence: PersistenceServiceProtocol
    private let router: AppRouter

    init(persistence: PersistenceServiceProtocol,
         router: AppRouter) {
        self.persistence = persistence
        self.router = router
    }

    func onAppear() {
        loadProfile()
    }

    private func loadProfile() {
        do {
            let profile = try persistence.createProfileIfNeeded()

            fullName = profile.fullName
            email = profile.email
            phone = profile.phone

            if let data = profile.imageData {
                image = UIImage(data: data)
            } else {
                image = nil
            }

        } catch {
            print("Failed to load profile: \(error)")
        }
    }

    func editTapped() {
        router.go(.editProfile)
    }
}
