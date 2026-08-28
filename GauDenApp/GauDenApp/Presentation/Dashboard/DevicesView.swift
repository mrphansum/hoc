import SwiftUI

struct DevicesView: View {
    var body: some View {
        NavigationStack {
            VStack {
                ContentUnavailableView("Chưa kết nối thiết bị phần cứng", systemImage: "hardwareid", description: Text("Danh sách các mạch điều khiển ngoại vi và thiết bị phần cứng thông minh của bạn sẽ xuất hiện tại đây."))
            }
            .navigationTitle("Quản lý thiết bị")
        }
    }
}
