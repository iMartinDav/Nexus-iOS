---
name: swiftlint-swiftformat
description: Setup and configure SwiftLint and SwiftFormat for code quality
tags: [ios, swiftlint, swiftformat, code-quality, linting]
version: 1.0.0
author: Nexus-iOS
---

# SwiftLint & SwiftFormat Skill

This skill configures SwiftLint and SwiftFormat for consistent iOS code quality.

## Prerequisites

```bash
# Install via Homebrew
brew install swiftlint swiftformat

# Or via CocoaPods
pod 'SwiftLint'
pod 'SwiftFormat'
```

## Quick Setup

When user asks to setup linting, follow these steps:

### 1. Create .swiftlint.yml

Create `.swiftlint.yml` at project root:

```yaml
# SwiftLint Configuration
disabled_rules:
  - trailing_whitespace
  - todo

opt_in_rules:
  - empty_count
  - closure_spacing
  - explicit_init
  - fatal_error_message
  - first_where
  - implicitly_unwrapped_optional
  - overridden_super_call
  - private_outlet
  - redundant_nil_coalescing
  - sorted_imports

excluded:
  - Pods
  - Carthage
  - build
  - DerivedData
  - .build

line_length:
  warning: 120
  error: 200
  ignores_comments: true
  ignores_urls: true

type_body_length:
  warning: 300
  error: 500

file_length:
  warning: 500
  error: 1000

identifier_name:
  min_length:
    warning: 2
    error: 1
  max_length:
    warning: 60
    error: 80
  excluded:
    - id
    - x
    - y
    - z

type_name:
  min_length:
    warning: 3
    error: 2
  max_length:
    warning: 50
    error: 60

function_body_length:
  warning: 50
  error: 100

nesting:
  type_level:
    warning: 3
  function_level:
    warning: 5
```

### 2. Create .swiftformat

Create `.swiftformat` at project root:

```yaml
# SwiftFormat Configuration
--swiftversion 5.9
--indent 2
--indentcase true
--trimwhitespace always
--voidtype void
--stripunusedargs closure-only
--maxwidth 120
--wraparguments before-first
--wrapcollections before-first
--disable redundantRawValues
--enable isEmpty
--enable wrapMultilineStatementBraces
--disable andOperator
--disable wrapMultilineParameters

# Excluded files
--exclude Pods,Carthage,build,DerivedData,.build
```

### 3. Add to Xcode Build Phase

In Xcode, go to Build Phases → New Run Script Phase:

```bash
# SwiftLint
if which swiftlint > /dev/null; then
  swiftlint lint --config .swiftlint.yml
else
  echo "warning: SwiftLint not installed"
fi

# SwiftFormat
if which swiftformat > /dev/null; then
  swiftformat .
else
  echo "warning: SwiftFormat not installed"
fi
```

### 4. Create Gemfile

Create `Gemfile`:

```ruby
source "https://rubygems.org"

gem "swiftlint"
gem "swiftformat"
```

## Common Commands

```bash
# Lint entire project
swiftlint lint

# Lint and fix
swiftlint lint --fix

# Format entire project
swiftformat .

# Check without modifying
swiftformat . --lint

# Lint specific file
swiftlint lint path/to/File.swift

# Generate report
swiftlint lint --reporter json > swiftlint-report.json
```

## GitHub Actions Integration

```yaml
name: Lint

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  lint:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Install SwiftLint
        run: brew install swiftlint
      
      - name: Install SwiftFormat
        run: brew install swiftformat
      
      - name: Lint
        run: swiftlint lint --strict
      
      - name: Format check
        run: swiftformat . --lint
```

## VS Code Integration

Install extensions:
- SwiftLint for VS Code
- SwiftFormat for VS Code

Add to `.vscode/settings.json`:

```json
{
  "swiftlint.args": ["--config", ".swiftlint.yml"],
  "swiftformat.args": ["--config", ".swiftformat"],
  "editor.formatOnSave": true
}
```

## Best Practices

1. **Run on save** - Auto-format on save
2. **CI enforcement** - Fail builds on lint errors
3. **Gradual adoption** - Start with warnings, then errors
4. **Custom rules** - Add project-specific rules
5. **Version control** - Commit config files