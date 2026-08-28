import Foundation

final class RegisterUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    // 🛠️ Thay đổi kiểu trả về thành UserEntity
    func execute(name: String, email: String, password: String) async throws -> UserEntity {
        let cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanEmail = email.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        return try await repository.register(name: cleanName, email: cleanEmail, password: password)
    }
}
