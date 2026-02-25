//
//  SwiftDataStack.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 26/02/2026.
//

import SwiftData

@MainActor
final class SwiftDataStack {
    static let shared = SwiftDataStack()
    
    let container: ModelContainer
    let context: ModelContext
    @MainActor
    private init() {
        do {
            self.container = try ModelContainer(for: Profile.self)
            self.context = container.mainContext
        }catch{
            fatalError("\(Strings.Validator.errorSwiftData): \(error)")
        }
        
    }
}
