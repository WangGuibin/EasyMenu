# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

EasyMenu is an iOS library (iOS 13.0+) that provides a lightweight wrapper around `UIMenu` and `UIContextMenuInteraction` to simplify adding context menus to any `UIView`. The library is written in Objective-C and uses modern iOS APIs.

## Architecture

The codebase follows a modular architecture with clear separation of concerns:

### Core Components

- **EasyMenuItem**: Data model for individual menu items, supports hierarchical menus
- **EasyMenuConfig**: Configuration model for static menus
- **EasyMenuManager**: Core logic controller implementing `UIContextMenuInteractionDelegate`
- **EasyMenuCompatibility**: System compatibility utilities and safe API wrappers

### Extensions (Categories)

- **UIView+EasyMenu**: Primary API entry point for all views
- **UIButton+EasyMenu**: Convenience methods for button-specific menu patterns
- **UITableView+EasyMenu**: Specialized extensions for table view context menus

### Key Design Patterns

- Uses Associated Objects (`objc_setAssociatedObject`) to bind menu managers to views
- Delegate pattern for handling `UIContextMenuInteraction` callbacks
- Block-based API for dynamic menu generation
- Category extensions for clean API integration

## Development Commands

This is an iOS library project using Xcode:

### Building
```bash
# Open in Xcode
open EasyMenuDemo.xcodeproj

# Build from command line
xcodebuild -project EasyMenuDemo.xcodeproj -scheme EasyMenuDemo -configuration Debug build
```

### Testing
```bash
# Run tests (if available)
xcodebuild test -project EasyMenuDemo.xcodeproj -scheme EasyMenuDemo -destination 'platform=iOS Simulator,name=iPhone 15'
```

### CocoaPods Integration
The library supports CocoaPods distribution via `EasyMenu.podspec`.

## File Structure

```
EasyMenuDemo/EasyMenu/          # Core library files
├── EasyMenu.h                  # Main header file
├── EasyMenuItem.h/m            # Menu item model
├── EasyMenuConfig.h/m          # Menu configuration
├── EasyMenuManager.h/m         # Core menu management
├── EasyMenuCompatibility.h/m   # iOS version compatibility
├── UIView+EasyMenu.h/m         # Base view extensions
├── UIButton+EasyMenu.h/m       # Button convenience methods  
└── UITableView+EasyMenu.h/m    # Table view extensions
```

## API Usage Patterns

### Static Menu Configuration
```objc
EasyMenuConfig *config = [EasyMenuConfig configWithTitle:@"Menu" items:@[
    [EasyMenuItem itemWithTitle:@"Action" image:nil handler:^{ /* action */ }]
]];
[view em_addMenuWithConfig:config];
```

### Dynamic Menu Generation
```objc
[view em_addMenuWithDynamicProvider:^EasyMenuConfig * _Nullable(__kindof UIView *view) {
    // Generate menu based on current state
    return [EasyMenuConfig configWithTitle:@"Dynamic" items:menuItems];
}];
```

### Trigger Modes (iOS 14.0+)
The library supports both long-press (default) and tap-to-show menu modes:
- `EasyMenuTriggerModeLongPress`: Traditional long-press activation
- `EasyMenuTriggerModeTap`: Direct tap activation (iOS 14.0+)

## Important Implementation Details

### Memory Management
- Uses ARC (Automatic Reference Counting)
- Automatic cleanup of `UIContextMenuInteraction` instances
- Associated objects are properly managed through view lifecycle

### iOS Version Compatibility
- Minimum deployment target: iOS 13.0 (for UIContextMenu support)
- Optional iOS 14.0+ features (tap-triggered menus) with automatic fallback
- Uses `API_AVAILABLE` annotations and runtime version checks

### System Integration
- Leverages `UIContextMenuInteraction` and `UIMenu` APIs
- Supports system-style animations and visual feedback
- Compatible with VoiceOver and accessibility features

## Common Development Tasks

When working with this codebase:

1. **Adding new menu item types**: Extend `EasyMenuItem` class
2. **Supporting new view types**: Add category extensions following existing patterns  
3. **Compatibility updates**: Update `EasyMenuCompatibility` for new iOS versions
4. **API changes**: Update main `EasyMenu.h` header imports

## Testing and Validation

The demo app (`EasyMenuDemo`) provides comprehensive examples of all features. Key test scenarios include:
- Basic static menus on various view types
- Dynamic menu generation with state changes
- Nested submenu functionality
- iOS version compatibility across different devices
- Memory management under view controller transitions