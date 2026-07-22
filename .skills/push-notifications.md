---
name: Push Notifications
description: Setting up UNUserNotificationCenter
tags: [notifications, apns, push]
---
# Push Notifications

```swift
import UserNotifications
import UIKit

class NotificationHandler: NSObject, UNUserNotificationCenterDelegate {
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted {
                DispatchQueue.main.async {
                    UIApplication.shared.registerForRemoteNotifications()
                }
            }
        }
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
        return [.banner, .sound]
    }
}
```
