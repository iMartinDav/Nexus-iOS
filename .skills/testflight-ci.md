---
name: TestFlight CI
description: GitHub Actions integration for TestFlight
tags: [ci, github-actions, testflight]
---
# TestFlight CI

```yaml
name: TestFlight Release
on:
  push:
    branches: [ "main" ]

jobs:
  build:
    runs-on: macos-latest
    steps:
    - uses: actions/checkout@v3
    - name: Set up Fastlane
      run: bundle install
    - name: Build and Upload
      run: bundle exec fastlane beta
      env:
        MATCH_PASSWORD: ${{ secrets.MATCH_PASSWORD }}
        APP_STORE_CONNECT_API_KEY: ${{ secrets.ASC_API_KEY }}
```
