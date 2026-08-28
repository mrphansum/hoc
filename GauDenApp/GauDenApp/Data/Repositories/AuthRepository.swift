import Foundation


import Foundation

protocol AuthRepositoryProtocol {
    func pingServer() async -> Bool
    func login(email: String, password: String) async throws -> UserEntity
    // 🛠️ Thay đổi String thành UserEntity
    func register(name: String, email: String, password: String) async throws -> UserEntity
    func executeTokenRefresh() async throws -> Bool
}


import Foundation

final class AuthRepository: AuthRepositoryProtocol {
    private let network: NetworkClientProtocol
    private let storage: SessionStorageProtocol
    
    init(network: NetworkClientProtocol, storage: SessionStorageProtocol) {
        self.network = network
        self.storage = storage
    }
    
    func pingServer() async -> Bool {
        return await network.ping(AuthEndpoint.ping)
    }
    
    func login(email: String, password: String) async throws -> UserEntity {
        let payload = LoginRequest(email: email, password: password)
        let response: AuthResponseDTO = try await network.request(AuthEndpoint.login(payload))
        
        guard response.success, let userDTO = response.user,
              let accTok = response.token, let refTok = response.refreshToken else {
            throw APIError.serverMessage(response.message)
        }
        
        let entity = UserEntity(id: userDTO.id, name: userDTO.name, email: userDTO.email)
        storage.persistUser(user: entity)
        storage.persistTokens(accessToken: accTok, refreshToken: refTok)
        return entity
    }
    
    // 🛠️ SỬA HÀM NÀY: Thay đổi kiểu trả về từ String thành UserEntity
    func register(name: String, email: String, password: String) async throws -> UserEntity {
        let payload = RegisterRequest(name: name, email: email, password: password)
        let response: AuthResponseDTO = try await network.request(AuthEndpoint.register(payload))
        
        // Kiểm tra xem phản hồi có đầy đủ thông tin User và cặp Tokens không
        guard response.success, let userDTO = response.user,
              let accTok = response.token, let refTok = response.refreshToken else {
            throw APIError.serverMessage(response.message)
        }
        
        let entity = UserEntity(id: userDTO.id, name: userDTO.name, email: userDTO.email)
        
        // 🔒 TIẾN HÀNH LƯU TRỮ VÀO KEYCHAIN & USERDEFAULTS NGAY TẠI ĐÂY
        storage.persistUser(user: entity)
        storage.persistTokens(accessToken: accTok, refreshToken: refTok)
        
        return entity
    }
    
    func executeTokenRefresh() async throws -> Bool {
        guard let activeRefreshToken = storage.fetchRefreshToken() else { return false }
        
        do {
            let response: AuthResponseDTO = try await network.request(AuthEndpoint.refresh(activeRefreshToken))
            if response.success, let acc = response.token, let ref = response.refreshToken {
                storage.persistTokens(accessToken: acc, refreshToken: ref)
                return true
            }
        } catch {
            storage.clearAll()
            return false
        }
        return false
    }
}
