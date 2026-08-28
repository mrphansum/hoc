import Foundation

@MainActor
final class AppState: ObservableObject {
    @Published var currentUser: UserEntity?
    @Published var isLoggedIn: Bool = false
    
    private let storage: SessionStorageProtocol
    
    init(storage: SessionStorageProtocol = SessionStorage()) {
        self.storage = storage
        self.restoreSession()
    }
    
    func grantAccess(for user: UserEntity) {
        self.currentUser = user
        self.isLoggedIn = true
    }
    
    func revokeAccess() {
        storage.clearAll()
        self.currentUser = nil
        self.isLoggedIn = false
    }
    
    private func restoreSession() {
        if let storedUser = storage.fetchUser(), storage.fetchRefreshToken() != nil {
            self.currentUser = storedUser
            self.isLoggedIn = true
        }
    }
}
