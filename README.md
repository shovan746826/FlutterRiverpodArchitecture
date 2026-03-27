# BS23 Task

A Flutter application demonstrating secure session handling, clean architecture, and transaction management for a fintech domain.

## 🚀 Architecture Overview
This project follows **Clean Architecture** to ensure separation of concerns and testability:

* State Management: Riverpod


## 📂 Project Structure

```plaintext
lib/
│
├── core/
│   ├── config/
│   │   ├── network/
│   │   ├── api_config.dart
│   │   ├── app_constant_config.dart
│   │   ├── asset_config.dart
│   │   ├── color_config.dart
│   │   ├── router_config.dart
│   │   ├── size_config.dart
│   │   └── theme_config.dart
│   │
│   ├── global/
│   │   ├── global_features/
│   │   ├── util/
│   │   └── widgets/
├── features/
│   ├── dashboard/
│   │   ├── controller/   # Business logic (Riverpod controllers)
│   │   ├── model/
│   │   │   ├── request/  # API request models
│   │   │   └── response/ # API response models
│   │   ├── presentation/
│   │   │   ├── component/ # Reusable UI widgets
│   │   │   └── page/      # Screens / Pages
│   │   ├── provider/     # Riverpod providers
│   │   └── repository/   # Data layer (API calls)
│   │
│   ├── sign_in/          # Authentication module
│   └── splash/           # Splash screen
│
└── main.dart
```

