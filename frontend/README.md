# Coffee Taste! - Flutter App

A modern Flutter application built with BLoC (Business Logic Component) pattern for clean separation of concerns between UI and business logic.

## 🏗️ Architecture

This app follows the **BLoC (Business Logic Component) pattern** which provides:

- **Separation of Concerns**: UI is completely separated from business logic
- **Testability**: Business logic can be easily unit tested
- **Reusability**: BLoCs can be reused across different UI components
- **Predictable State Management**: Clear state transitions and data flow

## 📁 Project Structure

```
lib/
├── blocs/                    # Business Logic Components
│   ├── app/                 # Main app coordination
│   ├── auth/                # Authentication logic
│   ├── backend/             # Backend connectivity
│   ├── products/            # Product management
│   ├── orders/              # Order management
│   └── favorites/           # Favorites management
├── config/                  # App configuration
├── services/                # API and external services
├── page/                    # UI pages/screens
├── ui/                      # Reusable UI components
└── themes/                  # App theming
```

## 🔧 Dependencies

```yaml
dependencies:
  flutter_bloc: ^8.1.3      # BLoC pattern implementation
  equatable: ^2.0.5         # Value equality for BLoC states
  dio: ^5.4.0               # HTTP client for API calls
  shared_preferences: ^2.2.2 # Local storage for tokens
  provider: ^6.1.1          # State management (for themes)
  google_fonts: ^6.1.0      # Custom fonts
```

## 🚀 Getting Started

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Configure Backend

Update the backend URL in `lib/config/app_config.dart`:

```dart
class AppConfig {
  static const String baseUrl = 'http://YOUR_BACKEND_IP:3000';
  // ... other config
}
```

### 3. Run the App

```bash
flutter run
```

## 📱 Features

- **Authentication**: Login/Registration with JWT tokens
- **Product Browsing**: View coffee products and categories
- **Favorites**: Save and manage favorite items
- **Orders**: Track order history
- **Theme Support**: Light/Dark mode switching
- **Backend Connectivity**: Real-time backend status checking

## 🔐 Authentication Flow

1. **Login**: User enters credentials → `AuthBloc` processes → JWT stored locally
2. **Token Management**: Automatic token inclusion in API requests
3. **Logout**: Token cleared → User redirected to login screen
4. **Persistence**: Tokens survive app restarts

## 🏗️ BLoC Implementation

### Example: Authentication BLoC

```dart
// Events
class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  // ...
}

// States
class AuthAuthenticated extends AuthState {
  final String token;
  final Map<String, dynamic> user;
  // ...
}

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  // Event handlers
  on<AuthLoginRequested>(_onLoginRequested);
  // ...
}
```

### Using BLoCs in UI

```dart
BlocConsumer<AuthBloc, AuthState>(
  listener: (context, state) {
    if (state is AuthAuthenticated) {
      // Navigate to home
    }
  },
  builder: (context, state) {
    if (state is AuthLoading) {
      return CircularProgressIndicator();
    }
    return LoginButton();
  },
)
```

## 🔌 API Service

The `ApiService` class handles all HTTP requests with:

- **Automatic Token Management**: JWT tokens automatically included in requests
- **Error Handling**: Centralized error handling and token refresh
- **Interceptors**: Request/response modification for authentication
- **Persistent Storage**: Tokens stored in SharedPreferences

## 🧪 Testing

BLoC pattern makes testing easy:

```dart
// Test events
bloc.add(AuthLoginRequested(email: 'test@example.com', password: 'password'));

// Verify states
expect(bloc.state, isA<AuthLoading>());
await untilCalled(bloc.emit);
expect(bloc.state, isA<AuthAuthenticated>());
```

## 🚀 Benefits of This Architecture

1. **Maintainable**: Clear separation of concerns
2. **Scalable**: Easy to add new features
3. **Testable**: Business logic can be unit tested
4. **Reusable**: BLoCs can be shared across screens
5. **Predictable**: Clear data flow and state management

## 🔄 State Management Flow

```
UI → Event → BLoC → State → UI
  ↑                                    ↓
  ←─────────── BLoC ←─────────────── State
```

## 📝 Adding New Features

1. **Create BLoC**: Define events, states, and business logic
2. **Update API Service**: Add new endpoints if needed
3. **Create UI**: Build UI components that consume BLoC states
4. **Register BLoC**: Add to main.dart providers

## 🐛 Troubleshooting

### Common Issues

1. **Backend Connection**: Check `AppConfig.baseUrl` and network connectivity
2. **Authentication**: Verify JWT token format and expiration
3. **State Updates**: Ensure BLoC events are properly dispatched

### Debug Mode

Enable debug logging:

```dart
BlocOverrides.runZoned(
  () => runApp(MyApp()),
  blocObserver: SimpleBlocObserver(),
);
```

## 📚 Resources

- [Flutter BLoC Documentation](https://bloclibrary.dev/)
- [Dio HTTP Client](https://pub.dev/packages/dio)
- [Equatable Package](https://pub.dev/packages/equatable)

## 🤝 Contributing

1. Follow the BLoC pattern for new features
2. Maintain separation of concerns
3. Write tests for business logic
4. Update documentation for API changes

## 📄 License

This project is licensed under the MIT License.
