# User Management & Block System 👥

A professional Flutter application for user management with blocking system, featuring clean architecture, state management with Provider, localization support (Arabic & English), and responsive design.

## ✨ Features

- 📱 **Clean Architecture**: Well-organized folder structure with separation of concerns
- 🔄 **State Management**: Provider for efficient state management
- 🖼️ **Firebase Storage**: User images stored in Firebase with automatic loading
- 🌐 **Localization**: Full support for Arabic and English languages
- 🎨 **Theme Support**: Light & Dark mode with system default option
- 📄 **Pagination**: Lazy loading with infinite scroll
- 🚫 **Block System**: Block/unblock users with persistent storage
- 📱 **Responsive Design**: Adapts to different screen sizes (mobile, tablet, desktop)
- ⚡ **Performance**: Optimized with const constructors to minimize rebuilds
- 🎯 **Clean Code**: Well-structured, documented, and maintainable code

## 🎨 Color Palette

- **Primary Blue**: `#4A70A9`
- **Light Blue**: `#8FABD4`
- **Cream White**: `#EFECE3`

## 📁 Project Structure

```
lib/
├── constants/          # App constants and colors
│   ├── app_colors.dart
│   └── app_constants.dart
├── l10n/              # Localization files
│   ├── app_en.arb
│   └── app_ar.arb
├── models/            # Data models
│   ├── user_model.dart
│   └── users_response.dart
├── providers/         # State management
│   ├── user_provider.dart
│   ├── block_provider.dart
│   ├── theme_provider.dart
│   └── locale_provider.dart
├── screens/           # App screens
│   ├── home_screen.dart
│   ├── users_screen.dart
│   ├── blocked_users_screen.dart
│   └── settings_screen.dart
├── services/          # Business logic
│   ├── api_service.dart
│   ├── storage_service.dart
│   └── firebase_storage_service.dart
├── theme/             # Theme configuration
│   └── app_theme.dart
├── utils/             # Utility functions
│   └── responsive_utils.dart
├── widgets/           # Reusable widgets
│   ├── user_card.dart
│   ├── firebase_image_widget.dart
│   ├── loading_widget.dart
│   ├── error_widget.dart
│   └── empty_state_widget.dart
├── firebase_options.dart
└── main.dart          # App entry point
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd app
```

2. Install dependencies
```bash
flutter pub get
```

3. Configure Firebase (see FIREBASE_STORAGE_SETUP.md)
```bash
# Update lib/firebase_options.dart with your Firebase config
# Add google-services.json (Android)
# Add GoogleService-Info.plist (iOS)
```

4. Generate localization files
```bash
flutter gen-l10n
```

5. Run the app
```bash
flutter run
```

## 📦 Dependencies

### Core Dependencies
- `provider: ^6.1.2` - State management
- `http: ^1.2.0` - HTTP requests
- `shared_preferences: ^2.2.2` - Local storage
- `intl: ^0.20.2` - Internationalization

### Firebase
- `firebase_core: ^2.24.2` - Firebase core functionality
- `firebase_auth: ^4.16.0` - Authentication (optional)
- `cloud_firestore: ^4.14.0` - Database (optional)
- `firebase_storage: ^11.6.0` - Image storage ✨

### UI Dependencies
- `flutter_spinkit: ^5.2.0` - Loading indicators

## 🌐 API

The app uses [ReqRes API](https://reqres.in/api) for demo purposes:
- **Endpoint**: `https://reqres.in/api/users`
- **Pagination**: Supports page-based pagination
- **Page Size**: 10 users per page

## 🔧 Configuration

### Changing API Endpoint

Edit `lib/constants/app_constants.dart`:
```dart
static const String baseUrl = 'YOUR_API_URL';
```

### Changing Colors

Edit `lib/constants/app_colors.dart`:
```dart
static const Color primaryBlue = Color(0xFF4A70A9);
static const Color lightBlue = Color(0xFF8FABD4);
static const Color creamWhite = Color(0xFFEFECE3);
```

## 📱 Screens

### 1. Users Screen
- Display list of users with pagination
- Search functionality
- Pull-to-refresh
- Block/unblock users

### 2. Blocked Users Screen
- Show all blocked users
- Unblock functionality

### 3. Settings Screen
- Theme selection (Light/Dark/System)
- Language selection (English/Arabic)
- Statistics display

## 🎯 Key Features Implementation

### Lazy Loading & Pagination
- Automatically loads more users when scrolling to 80% of the list
- Smooth infinite scroll experience

### State Management
- Provider pattern for clean state management
- Separate providers for different concerns (user, block, theme, locale)

### Responsive Design
- Adapts to different screen sizes
- Responsive padding, font sizes, and layout
- Support for mobile, tablet, and desktop

### Localization
- Full RTL support for Arabic
- Easy to add new languages
- Type-safe translations

## 🧪 Testing

Run tests:
```bash
flutter test
```

## 📄 License

This project is for demonstration purposes.

## 👨‍💻 Developer Notes

### Clean Code Practices
- ✅ Separation of concerns
- ✅ Const constructors for performance
- ✅ Descriptive variable names
- ✅ Comprehensive documentation
- ✅ Error handling
- ✅ Type safety

### Performance Optimizations
- Const constructors to minimize rebuilds
- Efficient state management
- Lazy loading for large lists
- Image caching
- Debounced search

## 🔮 Future Enhancements

- [ ] Image upload UI for new users
- [ ] Image editing and cropping
- [ ] Firebase authentication
- [ ] User profiles
- [ ] Advanced filtering
- [ ] Export blocked users
- [ ] Analytics dashboard
- [ ] Push notifications
- [ ] Image caching with cached_network_image

## 📞 Support

For support, please contact the development team.

## 🖼️ Firebase Storage Integration

This app uses Firebase Storage to store and retrieve user profile images. The API returns only the image filename, and the app fetches the actual image from Firebase Storage.

### Key Features:
- **Automatic Image Loading**: Images are automatically fetched from Firebase Storage using the filename from the API
- **Error Handling**: Graceful fallback for missing images
- **Loading States**: Smooth loading indicators while fetching images
- **Circular Avatars**: Custom circular image widget for user avatars

### Setup Guide:
See `FIREBASE_STORAGE_SETUP.md` for complete Firebase Storage integration documentation.

### Storage Structure:
```
gs://technical-assignment-a487e.firebasestorage.app/
└── users/
    ├── osama-2-01.jpg
    ├── IMG_2701.jpg
    └── ... (other user images)
```

---

Made with ❤️ using Flutter
