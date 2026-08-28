import SwiftUI

struct MainDashboardView: View {
    @State private var activeTab: Int = 0
    @StateObject private var notificationManager = NotificationManager()
    
    var body: some View {
        TabView(selection: $activeTab) {
            HomeView()
                .tabItem { Label("Trang chủ", systemImage: "house.fill") }
                .tag(0)
                
            DevicesView()
                .tabItem { Label("Thiết bị", systemImage: "cpu") }
                .tag(1)
                
            NotificationCenterView(manager: notificationManager)
                .tabItem { Label("Thông báo", systemImage: "bell.fill") }
                .tag(2)
        }
        .task {
            await notificationManager.checkPermissionStatus()
        }
    }
}
