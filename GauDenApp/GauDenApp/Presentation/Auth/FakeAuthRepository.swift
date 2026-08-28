// MARK: - 1. Tạo class Mock độc lập để Xcode tự sinh các hàm thiếu
class PreviewAuthRepository: AuthRepositoryProtocol {
    func pingServer() async -> Bool {
        return true
    }
    
    func login(email: String, password: String) async throws -> UserEntity {
        // Giả lập trả về một UserEntity dummy.
        return UserEntity(id: "123", name: "Gấu Đen", email: email)
    }
    
    func register(name: String, email: String, password: String) async throws -> UserEntity {
        // Đã sửa: Trả về đúng đối tượng UserEntity thay vì chuỗi String
        return UserEntity(id: "124", name: name, email: email)
    }
    
    func executeTokenRefresh() async throws -> Bool {
        return true
    }
}
