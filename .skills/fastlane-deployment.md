---
name: Fastlane Deployment
description: Automated beta and release deployment
tags: [fastlane, cd, release]
---
# Fastlane Deployment

```ruby
default_platform(:ios)

platform :ios do
  desc "Push a new beta build to TestFlight"
  lane :beta do
    match(type: "appstore")
    build_app(workspace: "Nexus.xcworkspace", scheme: "NexusApp")
    upload_to_testflight
  end
end
```
