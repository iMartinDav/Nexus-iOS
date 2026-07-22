---
name: WidgetKit & Live Activities
description: Creating widgets and live activities using ActivityKit
tags: [widgetkit, live-activities, dynamic-island]
---
# Live Activities

```swift
import ActivityKit
import WidgetKit
import SwiftUI

struct CryptoDeliveryAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var status: String
    }
    var txHash: String
}

// Widget Configuration
@main
struct CryptoWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: CryptoDeliveryAttributes.self) { context in
            Text(context.state.status)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    Text(context.state.status)
                }
            } compactLeading: {
                Icon()
            } compactTrailing: {
                Text("Tx")
            } minimal: {
                Icon()
            }
        }
    }
}
```
