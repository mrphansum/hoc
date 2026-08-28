import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()
                Image(systemName: "checkmark.shield.fill").font(.system(size: 72)).foregroundStyle(.green)
                Text("Xác thực an toàn thành công").font(.headline).foregroundColor(.secondary)
                
                VStack(spacing: 6) {
                    Text(appState.currentUser?.name ?? "Kỹ sư").font(.title2.bold())
                    Text(appState.currentUser?.email ?? "").font(.subheadline).foregroundStyle(.secondary)
                }
                .padding().background(Color(.secondarySystemGroupedBackground)).clipShape(RoundedRectangle(cornerRadius: 12))
                
                Spacer()
                Button(role: .destructive) { appState.revokeAccess() } label: {
                    Label("Đăng xuất hệ thống", systemImage: "power")
                        .frame(maxWidth: .infinity).frame(height: 50)
                        .background(Color.red.opacity(0.1)).foregroundColor(.red)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal, 24).padding(.bottom, 16)
            }
            .navigationTitle("Trung tâm điều khiển")
            .background(Color(.systemGroupedBackground))
        }
    }
}
