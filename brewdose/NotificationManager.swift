import Foundation
import UserNotifications

class NotificationManager {
    static func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted {
                print("✅ Permission granted")
            } else {
                print("❌ Permission denied")
            }
        }
    }

    static func scheduleOrderReady(seconds: Int, orderName: String) {
        if seconds <= 0 {
            return
        }

        let content = UNMutableNotificationContent()
        content.title = "Your order is ready ☕️"
        content.body = "\(orderName) is ready to pick up. Enjoy!"
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: Double(seconds), repeats: false)

        let request = UNNotificationRequest(identifier: "orderReady", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request)
    }
}
