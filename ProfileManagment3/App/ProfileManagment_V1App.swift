import SwiftUI
import SwiftData

@main
struct ProfileManagment_V1App: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: UserProfile.self)
    }
}
