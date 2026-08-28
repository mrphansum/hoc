import Foundation

protocol SessionStorageProtocol {
    func persistTokens(accessToken: String, refreshToken: String)
    func persistUser(user: UserEntity)
    func fetchUser() -> UserEntity?
    func fetchRefreshToken() -> String?
    func clearAll()
}

final class SessionStorage: SessionStorageProtocol {
    private let keychain: KeychainManagerProtocol
    private let userDefaults = UserDefaults.standard
    
    private let accessTokenKey  = "cfg_access_tok"
    private let refreshTokenKey = "cfg_refresh_tok"
    private let userModelKey    = "cfg_user_model"
    
    init(keychain: KeychainManagerProtocol = KeychainManager.shared) {
        self.keychain = keychain
    }
    
    func persistTokens(accessToken: String, refreshToken: String) {
        try? keychain.save(accessToken, for: accessTokenKey)
        try? keychain.save(refreshToken, for: refreshTokenKey)
    }
    
    func persistUser(user: UserEntity) {
        if let encoded = try? JSONEncoder().encode(user) {
            userDefaults.set(encoded, forKey: userModelKey)
        }
    }
    
    func fetchUser() -> UserEntity? {
        guard let data = userDefaults.data(forKey: userModelKey) else { return nil }
        return try? JSONDecoder().decode(UserEntity.self, from: data)
    }
    
    func fetchRefreshToken() -> String? {
        return keychain.read(for: refreshTokenKey)
    }
    
    func clearAll() {
        keychain.delete(for: accessTokenKey)
        keychain.delete(for: refreshTokenKey)
        userDefaults.removeObject(forKey: userModelKey)
    }
}
