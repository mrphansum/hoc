//
//  LoginUseCase 2.swift
//  GauDenApp
//
//  Created by admin on 20/6/26.
//


import Foundation

final class LoginUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(email: String, password: String) async throws -> UserEntity {
        let cleanEmail = email.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        return try await repository.login(email: cleanEmail, password: password)
    }
}
 
