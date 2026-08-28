import Foundation

struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct RegisterRequest: Codable {
    let name: String
    let email: String
    let password: String
}

struct AuthResponseDTO: Codable {
    let success: Bool
    let message: String
    let token: String?
    let refreshToken: String?
    let user: UserInfoDTO?
}

struct UserInfoDTO: Codable {
    let id: String
    let name: String
    let email: String
}
