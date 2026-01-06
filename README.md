# Multi-Platform SwiftUI App Template

A command-line-first template for building iOS, macOS, watchOS apps and widgets using only terminal tools. No Xcode IDE required.

## Prerequisites

- **Xcode** (for SDKs and simulators - IDE not needed)
- **Babashka** (`brew install borkdude/brew/babashka`)

```bash
# One-time setup
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -license accept
xcodebuild -downloadPlatform iOS      # Download iOS simulator runtime
xcodebuild -downloadPlatform watchOS  # Optional: for watchOS development
```

## Project Structure

```
.
├── Package.swift                 # Swift Package (shared code)
├── bb.edn                        # Babashka build tasks
├── TodoApp.xcodeproj/            # Multi-target Xcode project
├── Sources/
│   └── TodoCore/                 # Shared library
│       ├── TodoItem.swift        # Data models
│       └── TodoStore.swift       # Business logic
├── Apps/
│   ├── iOS/                      # iOS/iPadOS app
│   ├── macOS/                    # Native macOS app
│   ├── watchOS/                  # watchOS app
│   └── Widget/                   # WidgetKit extension
└── Resources/
    ├── iOS/Info.plist
    ├── macOS/Info.plist
    ├── watchOS/Info.plist
    └── Widget/Info.plist
```

## Commands

```bash
# iOS
bb ios:build          # Build for simulator
bb ios:run            # Build, install, and launch on simulator

# macOS
bb macos:build        # Build native macOS app
bb macos:run          # Build and launch

# watchOS
bb watch:build        # Build for watch simulator
bb watch:run          # Build and launch on watch simulator

# Widget
bb widget:build       # Build widget (included in iOS build)

# All Platforms
bb all:build          # Build everything

# Utilities
bb clean              # Remove build artifacts
bb devices            # List available simulators
bb schemes            # List Xcode schemes
bb shutdown           # Shutdown all simulators

# Swift Package
bb package:build      # Build TodoCore package
bb package:test       # Run package tests
```

## Architecture

### Shared Code (TodoCore)

All business logic lives in `Sources/TodoCore/` as a Swift Package. This code is shared across all platforms:

```swift
import TodoCore

let store = TodoStore()
store.add(title: "New todo")
store.toggle(todo)
```

### Platform Apps

Each platform has its own SwiftUI app in `Apps/`:

- **iOS**: Full-featured with navigation, sheets, swipe-to-delete
- **macOS**: Desktop-optimized with inline editing, keyboard focus
- **watchOS**: Compact UI optimized for small screens
- **Widget**: WidgetKit extension showing todo summary

### Data Persistence

Uses `UserDefaults` for simplicity. For production apps, consider:

- App Groups (for widget/app data sharing)
- SwiftData or Core Data
- CloudKit sync

## Customizing for New Projects

### 1. Rename the Project

```bash
# Update these files:
# - Package.swift (name, library name)
# - bb.edn (project, bundle-id-prefix)
# - TodoApp.xcodeproj/project.pbxproj (search/replace TodoApp, com.example)
# - All Info.plist files
```

### 2. Change Bundle Identifiers

Edit `project.pbxproj` and update:

- `com.example.TodoApp` (iOS)
- `com.example.TodoApp.macOS`
- `com.example.TodoApp.watchOS`
- `com.example.TodoApp.Widget`

### 3. Add New Shared Code

Add files to `Sources/TodoCore/` and make types/functions `public`.

### 4. Add App-Specific Features

Platform-specific code goes in `Apps/<platform>/`.

## Adding New Targets

### New App Extension

1. Create source files in `Apps/NewExtension/`
2. Create `Resources/NewExtension/Info.plist`
3. Add target to `project.pbxproj`:
   - PBXFileReference entries
   - PBXBuildFile entries
   - PBXNativeTarget
   - PBXSourcesBuildPhase
   - XCBuildConfiguration (Debug/Release)
   - XCConfigurationList
4. Create scheme in `xcshareddata/xcschemes/`
5. Add bb.edn tasks

## Why Command-Line?

- **Agent Friendly**: Agents can much more easily iterate
- **Reproducible**: Same commands work everywhere
- **Scriptable**: Easy CI/CD integration
- **Fast**: No IDE overhead
- **Transparent**: See exactly what's happening
- **Version Control Friendly**: Text-based configs

## Limitations

- Manual `project.pbxproj` editing is tedious for complex changes
- Consider [XcodeGen](https://github.com/yonaskolb/XcodeGen) or [Tuist](https://tuist.io/) for larger projects
- Previews require Xcode IDE (or use simulator for testing)

## License

MIT
