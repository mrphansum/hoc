import Foundation

final class TokenManagementUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    func refreshSessionIfNeeded() async throws -> Bool {
        return try await repository.executeTokenRefresh()
    }
}
