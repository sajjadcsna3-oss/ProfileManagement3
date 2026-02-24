import SwiftData
import UIKit

protocol PersistenceServiceProtocol {
    func fetchProfile() throws -> UserProfile?
    func createProfileIfNeeded() throws -> UserProfile
    func updateProfile(fullName: String, phone: String, image: UIImage?) throws
}
