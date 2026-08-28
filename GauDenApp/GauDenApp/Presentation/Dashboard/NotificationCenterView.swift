import SwiftUI

struct NotificationCenterView<T: NotificationManagerProtocol>: View {
    @ObservedObject var manager: T
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Cấu hình quyền ứng dụng")) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Thông báo đẩy (Push Notifications)")
                                .font(.body.weight(.medium))
                            Text(manager.isPermissionGranted ? "Đã kích hoạt" : "Chưa được cấp quyền")
                                .font(.caption).foregroundColor(manager.isPermissionGranted ? .green : .red)
                        }
                        Spacer()
                        if !manager.isPermissionGranted {
                            Button("Cấp quyền") {
                                Task { _ = await manager.requestPermission() }
                            }
                            .buttonStyle(.borderedProminent).controlSize(.small)
                        }
                    }
                }
                
                Section(header: Text("Nhật ký thông báo sự cố")) {
                    Text("Không có thông báo cảnh báo nào gần đây.").font(.subheadline).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Trung tâm cảnh báo")
        }
    }
}
