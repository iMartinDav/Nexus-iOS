# App Store Optimization (ASO)

## Description
Optimize iOS apps for App Store visibility, conversion, and organic discovery.

## When to Use
- Preparing app for App Store launch
- Improving app store ranking
- A/B testing app listings
- Monitoring app performance
- Seasonal optimization

## Metadata Optimization

### App Name
```
Length: 30 characters max
Strategy: Primary keyword + brand name
Example: "Nexus-iOS: AI Agent Harness"
```

### Subtitle
```
Length: 30 characters max
Strategy: Secondary keywords
Example: "Swift, TCA, SwiftUI, Core ML"
```

### Keywords
```
Length: 100 characters max
Strategy: Relevant, high-volume keywords
Example: "swift,swiftui,tca,coreml,fastlane,xcode,ios,macos,ai,agent"
```

### Description
```
Length: 4000 characters max
Structure:
1. Hook (first 3 lines)
2. Key features
3. Benefits
4. Social proof
5. Call to action
```

## Screenshots & Previews

### Screenshot Requirements
- **iPhone**: 6.7", 6.5", 5.5" displays
- **iPad**: 12.9", 10.5" displays
- **Format**: JPEG or PNG
- **Resolution**: @2x and @3x

### Preview Video
- **Length**: 15-30 seconds
- **Format**: H.264, HEVC
- **Resolution**: 1080p minimum
- **Content**: Show key features, not just UI

## A/B Testing

### Test Elements
1. App icon variations
2. Screenshot order
3. Preview video content
4. App name variations
5. Subtitle variations

### Test Duration
- Minimum: 7 days
- Recommended: 14-30 days
- Statistical significance: 95% confidence

## Localization

### Supported Languages
```swift
// Localizable.strings
"app.name" = "Nexus-iOS";
"app.subtitle" = "AI Agent Harness";
"app.description" = "The First Agent Operating System...";

// Localizable (iOS 16+)
"app.name" = String(localized: "app.name")
```

### Localization Checklist
- [ ] App name
- [ ] Subtitle
- [ ] Keywords
- [ ] Description
- [ ] Screenshots
- [ ] Preview video
- [ ] In-app strings
- [ ] What's New

## Performance Metrics

### Key Metrics
- **Impressions**: App Store views
- **Page Views**: Product page visits
- **Conversion Rate**: Page views → installs
- **Retention**: Day 1, Day 7, Day 30
- **Ratings**: Average rating, review count

### Tracking Tools
```swift
// App Analytics (Apple)
import StoreKit

func requestReview() {
    if #available(iOS 16.0, *) {
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: scene)
        }
    }
}
```

## Organic Growth

### Content Strategy
1. Regular updates (weekly/biweekly)
2. Seasonal content
3. User-generated content
4. Social media integration

### Engagement
1. Push notifications (re-engage)
2. In-app events
3. Widgets
4. App Clips

## Conversion Optimization

### Product Page
- **Above the fold**: Icon, name, subtitle, screenshot 1
- **First 3 screenshots**: Most important features
- **Preview video**: Show value proposition in first 5 seconds

### Call to Action
- Clear, benefit-focused
- Address user pain points
- Include social proof

## Common Mistakes

1. **Keyword stuffing** - Use keywords naturally
2. **Poor screenshots** - Show real app content, not just UI
3. **No A/B testing** - Always test variations
4. **Ignoring localization** - Support major languages
5. **Not tracking metrics** - Monitor and iterate

## Resources

- [App Store Connect Docs](https://developer.apple.com/help/app-store-connect/)
- [ASO Best Practices](https://developer.apple.com/app-store/product-page/)
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
