
import Foundation
import UserNotifications
@MainActor
protocol NotificationManagerProtocol: ObservableObject {
    var isPermissionGranted: Bool { get }
    func checkPermissionStatus() async
    func requestPermission() async -> Bool
}

@MainActor
final class NotificationManager: NotificationManagerProtocol {
    @Published var isPermissionGranted: Bool = false
    private let center = UNUserNotificationCenter.current()
    
    func checkPermissionStatus() async {
        let settings = await center.notificationSettings()
        isPermissionGranted = (settings.authorizationStatus == .authorized)
    }
    
    func requestPermission() async -> Bool {
        do {
            let granted = try await center.requestAuthorization(options: [.alert, .sound, .badge])
            self.isPermissionGranted = granted
            return granted
        } catch {
            self.isPermissionGranted = false
            return false
        }
    }
}
