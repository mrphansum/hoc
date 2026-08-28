import SwiftUI

struct LoginView: View {
    @ObservedObject var viewModel: AuthViewModel
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack(spacing: 20) {
            if let msg = viewModel.successMessage { SuccessBanner(message: msg) }
            VStack(spacing: 16) {
                AuthTextField(title: "Email", placeholder: "email@example.com", icon: "envelope.fill", text: $viewModel.emailText, keyboardType: .emailAddress)
                AuthSecureField(title: "Mật khẩu", placeholder: "Nhập mật khẩu", icon: "lock.fill", text: $viewModel.passwordText)
            }
            .padding(20).background(.background).clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.04), radius: 6, y: 2)
            
            Button {
                Task {
                    await viewModel.login { user in
                        appState.grantAccess(for: user)
                    }
                }
            } label: {
                HStack {
                    if viewModel.isLoading { ProgressView().tint(.white) }
                    else { Text("Đăng nhập").fontWeight(.semibold) }
                }
                .frame(maxWidth: .infinity).frame(height: 50)
                .background(viewModel.isLoginValid ? Color.blue : Color.gray.opacity(0.3))
                .foregroundColor(.white).clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(!viewModel.isLoginValid || viewModel.isLoading)
        }
        .padding(24)
    }
}
