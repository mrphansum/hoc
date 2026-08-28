import SwiftUI

struct AuthTabView: View {
    @State private var selectedTab = 0
    @StateObject private var viewModel: AuthViewModel
    
    init() {
        let net = NetworkClient()
        let sto = SessionStorage()
        let rep = AuthRepository(network: net, storage: sto)
        
        _viewModel = StateObject(wrappedValue: AuthViewModel(
            loginUseCase: LoginUseCase(repository: rep),
            registerUseCase: RegisterUseCase(repository: rep),
            tokenManagementUseCase: TokenManagementUseCase(repository: rep)
        ))
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                VStack(spacing: 8) {
                    Image(systemName: "bolt.shield.fill").font(.system(size: 64)).foregroundStyle(.blue).padding(.top, 32)
                    Text("Hệ thống Gấu Đen").font(.title.bold())
                    ServerStatusBadge(connected: viewModel.serverConnected, checking: viewModel.checkingServer)
                }
                .padding(.bottom, 24)
                
                Picker("", selection: $selectedTab) {
                    Text("Đăng nhập").tag(0)
                    Text("Đăng ký").tag(1)
                }
                .pickerStyle(.segmented).padding(.horizontal, 24)
                
                TabView(selection: $selectedTab) {
                    ScrollView { LoginView(viewModel: viewModel) }.tag(0)
                    ScrollView { RegisterView(viewModel: viewModel) }.tag(1)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
            }
            .background(Color(.systemGroupedBackground))
            .alert("Thông báo", isPresented: $viewModel.showAlert) {
                Button("Xác nhận", role: .cancel) {}
            } message: { Text(viewModel.alertMessage) }
            .task { await viewModel.checkServerConnection() }
        }
    }
}
