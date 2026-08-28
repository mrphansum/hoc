import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        Group {
            if appState.isLoggedIn {
                MainDashboardView() // Chuyển sang cụm giao diện Tab chính sau đăng nhập
            } else {
                AuthTabView()
            }
        }
        .animation(.easeInOut(duration: 0.25), value: appState.isLoggedIn)
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState.init())
}
