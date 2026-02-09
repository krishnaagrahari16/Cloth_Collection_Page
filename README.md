# Cloth Collection UI - Flutter Assignment

A Flutter application that displays a collection of clothing products using an expandable accordion-style interface. Built as part of a Flutter internship application.

## 📱 Features

- **Accordion-Style Collections**: Expandable and collapsible product collections
- **Single Expansion**: Only one collection can be expanded at a time
- **Smooth Animations**: Fluid expand/collapse transitions with animated icons
- **Product Grid Display**: Products displayed in a 4-column grid when expanded
- **Overflow Indicator**: Shows "+N" badge when more products exist
- **Responsive Cards**: Rounded corners with elevation for better UI/UX
- **Local Asset Images**: Uses bundled SVG clothing placeholders (no HTTP)
- **Error Handling**: Graceful fallback for failed image loads

## 🏗️ Project Structure

```
lib/
├── main.dart                          # App entry point
├── constants/
│   └── app_constants.dart            # UI constants and styling
├── models/
│   ├── collection.dart               # Collection data model
│   └── product.dart                  # Product data model
├── screens/
│   └── collections_screen.dart       # Main collections display screen
├── services/
│   └── mock_data_service.dart        # Mock data generation
└── widgets/
    └── collection_card.dart          # Reusable collection card widget
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code with Flutter extensions
- An emulator or physical device for testing

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd cloth_collection_ui
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Running on Different Platforms

- **Android**: `flutter run -d android`
- **iOS**: `flutter run -d ios` (macOS only)
- **Web**: `flutter run -d chrome`
- **Windows**: `flutter run -d windows`

## 🎨 Design Decisions

### Architecture

I chose a **clean architecture approach** with separation of concerns:
- **Models**: Define data structures for Collection and Product
- **Widgets**: Reusable UI components (CollectionCard)
- **Screens**: Full page layouts (CollectionsScreen)
- **Services**: Data providers (MockDataService)
- **Constants**: Centralized styling and configuration

This makes the code:
- Easy to test
- Simple to maintain
- Scalable for future features

### Key Implementation Choices

1. **StatefulWidget for CollectionsScreen**: Manages the state of which collection is expanded
2. **AnimatedCrossFade**: Provides smooth expand/collapse animations
3. **AnimatedRotation**: Rotates the dropdown arrow icon smoothly
4. **GridView**: Displays products in a responsive grid layout
5. **Stack Widget**: Overlays the "+N" indicator on product images
6. **Card Widget**: Provides elevation and rounded corners out of the box

### UI/UX Enhancements

- Used `InkWell` for material ripple effects on tap
- Loading indicators while images load from network
- Local assets load instantly without network failures
- Color changes between collapsed (gray) and expanded (white) states
- Smooth transitions with `Curves.easeInOut`

## 📦 Dependencies

All dependencies are from Flutter's core SDK - no external packages required:
- `flutter/material.dart` - Material Design widgets
- Built-in animation widgets (AnimatedCrossFade, AnimatedRotation)

## 🧪 Testing

Run the included tests:
```bash
flutter test
```

Run Flutter analyzer to check code quality:
```bash
flutter analyze
```

## 📝 Requirements Checklist

- [x] Display scrollable list of collection cards
- [x] Each card has a title (Collection 1, 2, etc.)
- [x] Show horizontal row of product images
- [x] Display +N overlay for additional images
- [x] Accordion icon indicates expanded/collapsed state
- [x] Cards have rounded corners and elevation
- [x] Local asset images (no network requests)
- [x] Tap to expand/collapse collections
- [x] Show products vertically when expanded (grid view)
- [x] Multiple collections (7 collections included)
- [x] Only one collection expanded at a time
- [x] Smooth animation during expansion/collapse

## 🔧 Customization

### Changing Number of Collections
Edit `mock_data_service.dart`:
```dart
return List.generate(10, (index) { // Change 7 to 10
```

### Adjusting Grid Layout
Edit `app_constants.dart`:
```dart
static const int maxVisibleProducts = 4; // Products per row
```

### Modifying Animation Speed
Edit `app_constants.dart`:
```dart
static const Duration expansionDuration = Duration(milliseconds: 300);
```

### Using Real Product Images
Replace the SVGs in `assets/images/` with real clothing photos and update `mock_data_service.dart` if needed.

## 🎓 Learning Outcomes

This project demonstrates understanding of:
- Flutter widget tree and composition
- State management with StatefulWidget
- Animation controllers and transitions
- Responsive layouts with GridView
- Network image handling
- Clean code architecture
- Material Design principles

## 🐛 Known Issues

- None at this time

## 🚧 Future Enhancements

- Add product detail view on image tap
- Implement real API integration
- Add search and filter functionality
- Cache images for better performance
- Add pull-to-refresh
- Support for favoriting collections

## 👨‍💻 Author

Created as part of a Flutter internship application assignment.

## 📄 License

This project is for educational purposes as part of an internship application.

