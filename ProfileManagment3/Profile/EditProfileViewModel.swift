import SwiftUI
import UIKit
import Combine
@MainActor
final class EditProfileViewModel: ObservableObject {

    private let persistence: PersistenceServiceProtocol
    let router: AppRouter

    @Published var fullName: String = ""
    @Published var email: String = ""
    @Published var phone: String = ""
    @Published var image: UIImage?

    init(persistence: PersistenceServiceProtocol,
         router: AppRouter) {

        self.persistence = persistence
        self.router = router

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
            }

        } catch {
            print("Load error: \(error)")
        }
    }

    func save() {

        do {
            try persistence.updateProfile(
                fullName: fullName,
                phone: phone,
                image: image
            )

            router.back()

        } catch {
            print("Save error: \(error)")
        }
    }
}
