

import Foundation
import Combine


@MainActor
final class AuthViewModel: ObservableObject {
    @Published var nameText     = ""
    @Published var emailText    = ""
    @Published var passwordText = ""
    
    @Published var isLoading    = false
    @Published var alertMessage = ""
    @Published var showAlert    = false
    @Published var successMessage: String?
    
    @Published var serverConnected = false
    @Published var checkingServer  = true
    
    private let loginUseCase: LoginUseCase
    private let registerUseCase: RegisterUseCase
    private let tokenManagementUseCase: TokenManagementUseCase
    
    init(loginUseCase: LoginUseCase, registerUseCase: RegisterUseCase, tokenManagementUseCase: TokenManagementUseCase) {
        self.loginUseCase = loginUseCase
        self.registerUseCase = registerUseCase
        self.tokenManagementUseCase = tokenManagementUseCase
    }
    
    var isLoginValid: Bool { emailText.contains("@") && !passwordText.isEmpty }
    var isRegisterValid: Bool { !nameText.trimmingCharacters(in: .whitespaces).isEmpty && emailText.contains("@") && passwordText.count >= 6 }
    
    func checkServerConnection() async {
        checkingServer = true
        // Giả lập hoặc gọi logic verify mạng
        isLoading = true
        do {
            let _ = try await tokenManagementUseCase.refreshSessionIfNeeded()
            serverConnected = true
        } catch {
            serverConnected = false
        }
        checkingServer = false
        isLoading = false
    }
    
    func login(successBlock: (UserEntity) -> Void) async {
        guard isLoginValid else { return }
        isLoading = true; successMessage = nil
        do {
            let user = try await loginUseCase.execute(email: emailText, password: passwordText)
            successBlock(user)
        } catch {
            alertMessage = error.localizedDescription
            showAlert = true
        }
        isLoading = false
    }
    
    func register(onSuccess: (UserEntity) -> Void) async {
        guard isRegisterValid else { return }
        isLoading = true
        successMessage = nil
        
        do {
            // Gọi UseCase nhận về thực thể UserEntity đã được ghi Keychain dưới tầng Data
            let userEntity = try await registerUseCase.execute(name: nameText, email: emailText, password: passwordText)
            
            // Kích hoạt hàm chuyển màn hình tự động
            onSuccess(userEntity)
            clearFields()
        } catch {
            alertMessage = error.localizedDescription
            showAlert = true
        }
        isLoading = false
    }
    
    private func clearFields() {
        nameText = ""
        emailText = ""
        passwordText = ""
    }
}
