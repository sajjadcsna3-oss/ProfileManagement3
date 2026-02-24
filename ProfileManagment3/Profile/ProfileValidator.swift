import Foundation

enum ValidationError: LocalizedError, Equatable {
    
    case emptyFullName
    case invalidPhone
    case none
    
    var errorDescription: String? {
        switch self {
        case .emptyFullName:
            return AppStrings.fullNameRequired
            
        case .invalidPhone:
            return AppStrings.phoneNumericError
            
        case .none:
            return nil
        }
    }
}

struct ProfileValidator {
    
    static func validateFullName(_ name: String) -> ValidationError {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if trimmed.isEmpty {
            return .emptyFullName
        }
        
        return .none
    }
    
    static func validatePhone(_ phone: String) -> ValidationError {
        
        if phone.isEmpty {
            return .none
        }
        
        if phone.range(of: "^[0-9]+$", options: .regularExpression) == nil {
            return .invalidPhone
        }
        
        return .none
    }
}
