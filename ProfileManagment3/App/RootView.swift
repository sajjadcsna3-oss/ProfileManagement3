import SwiftUI
import SwiftData

struct RootView: View {

    @Environment(\.modelContext) private var context
    @State private var environment = AppEnvironment()

    var body: some View {

        NavigationStack(path: $environment.router.path) {

            SplashView(
                viewModel: SplashViewModel(router: environment.router)
            )
            .navigationDestination(for: Core.Route.self) { route in

                switch route {

                case .home:
                    HomeView(router: environment.router)

                case .profile:
                    if let persistence = environment.persistenceService {
                        ProfileView(
                            viewModel: ProfileViewModel(
                                persistence: persistence,
                                router: environment.router
                            )
                        )
                    }

                case .editProfile:
                    if let persistence = environment.persistenceService {
                        EditProfileView(
                            viewModel: EditProfileViewModel(
                                persistence: persistence,
                                router: environment.router
                            )
                        )
                    }
                }
            }
        }
        .onAppear {
            environment.setupContext(context)
        }
    }
}
