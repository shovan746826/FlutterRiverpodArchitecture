# BS23 Task

A Flutter application demonstrating secure session handling, clean architecture, and transaction management for a fintech domain.

## 🚀 Architecture Overview
This project follows **Clean Architecture** to ensure separation of concerns and testability:

* State Management: Riverpod
* Networking: Dio
* Local Database: SharedPreferences
* Architecture: Feature-based (Clean & Scalable)
* Authentication: Basic Token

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

## 🔐 Security Decisions
To meet the "Fintech Readiness" requirements, the following measures were implemented:

* **Secure Storage:** Sensitive data (Mock Session Token) is stored using `flutter_secure_storage`.
* **No Plain-Text Storage:** Explicitly avoided `SharedPreferences` for sensitive credentials.
* **Re-authentication Flow:** Critical actions (Transaction Approval/Rejection) require a PIN/Biometric challenge before proceeding.
* **Session Guard:** A centralized logic checks for token validity on app launch and network requests.
* **Hardening:** * Timeouts configured on all network requests.
    * No sensitive keys committed to the repository.
    * Typed error handling to prevent information leakage in logs.

## 🛠️ Tech Stack
* **Networking:** Dio (with interceptors for session handling)
* **Local Security:** flutter_secure_storage
* **Testing:** Unit tests for Repository and State transitions.

## ⏱️ Trade-offs & Decisions
Given the **3-hour constraint**, the following priorities were set:
1.  **Quality over Quantity:** Focused on a robust security layer and clean networking rather than building a large number of features.
2.  **Mocking:** Used `JSONPlaceholder` for network simulation as per requirements, but mapped data to a domain-specific `Transaction` model.
3.  **UI Polish:** Prioritized "UX affordances" (loading indicators, error states) over complex custom animations.

## ⚙️ Setup Instructions
1.  **Clone the repo:**
    ```bash
    git clone [https://github.com/BrainStation23HR/Flutter_Ashiqur-Rahman-.git](https://github.com/BrainStation23HR/Flutter_Ashiqur-Rahman-.git)
    ```
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the app:**
    ```bash
    flutter run
    ```

---
*Developed for the BS23 Flutter Technical Test.*# FlutterRiverpodArchitecture
