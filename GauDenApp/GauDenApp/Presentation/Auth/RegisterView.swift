import SwiftUI

struct RegisterView: View {
    @ObservedObject var viewModel: AuthViewModel
    // 1. Khai báo AppState để thay đổi trạng thái đăng nhập toàn app
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack(spacing: 20) {
            if let msg = viewModel.successMessage { SuccessBanner(message: msg) }
            
            VStack(spacing: 16) {
                AuthTextField(title: "Họ và tên", placeholder: "Nguyễn Văn A", icon: "person.fill", text: $viewModel.nameText)
                AuthTextField(title: "Email", placeholder: "email@example.com", icon: "envelope.fill", text: $viewModel.emailText, keyboardType: .emailAddress)
                AuthSecureField(title: "Mật khẩu", placeholder: "Ít nhất 6 ký tự", icon: "lock.fill", text: $viewModel.passwordText)
                if !viewModel.passwordText.isEmpty { PasswordStrengthView(password: viewModel.passwordText) }
            }
            .padding(20).background(.background).clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.04), radius: 6, y: 2)
            
            Button {
                Task {
                    // 2. Thêm closure xử lý tự động đăng nhập khi tạo tài khoản thành công
                    await viewModel.register { user in
                        appState.grantAccess(for: user)
                    }
                }
            } label: {
                HStack {
                    if viewModel.isLoading { ProgressView().tint(.white) }
                    else { Text("Tạo tài khoản").fontWeight(.semibold) }
                }
                .frame(maxWidth: .infinity).frame(height: 50)
                // 3. Sửa lỗi cú pháp Color.gray
                .background(viewModel.isRegisterValid ? Color.blue : Color.gray.opacity(0.3))
                .foregroundColor(.white).clipShape(RoundedRectangle(cornerRadius: 12))
            }
            // 4. Bổ sung dấu "!" để khóa nút khi dữ liệu CHƯA hợp lệ
            .disabled(!viewModel.isRegisterValid || viewModel.isLoading)
        }
        .padding(24)
    }
}

#Preview {
    // 1. Khởi tạo Mock Repo vừa tạo ở trên
    let mockRepo = PreviewAuthRepository()
    
    // 2. Truyền Repo vào các UseCase thật của bạn
    let mockLogin = LoginUseCase(repository: mockRepo)
    let mockRegister = RegisterUseCase(repository: mockRepo)
    let mockToken = TokenManagementUseCase(repository: mockRepo)
    
    // 3. Đưa UseCases vào ViewModel
    let viewModel = AuthViewModel(
        loginUseCase: mockLogin,
        registerUseCase: mockRegister,
        tokenManagementUseCase: mockToken
    )
    
    // 4. Trả về View và tiêm (inject) AppState giả lập để Preview không bị crash
    RegisterView(viewModel: viewModel)
        .environmentObject(AppState())
}
