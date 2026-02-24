import SwiftUI
import SwiftData
import Observation

@MainActor
@Observable
final class AppEnvironment {

    var router = AppRouter()
    var persistenceService: PersistenceService?

    func setupContext(_ context: ModelContext) {
        if persistenceService == nil {
            let service = PersistenceService(context: context)
            persistenceService = service
            try? service.createProfileIfNeeded()
        }
    }
}
