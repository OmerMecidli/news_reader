# News Reader App

A modern, visually stunning news reader application built with Flutter. It implements Clean Architecture principles with a robust state management solution to provide a seamless user experience.

<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
</div>

## ✨ Features

*   **📰 Premium UI/UX:** A beautiful, edge-to-edge design using modern typography (Google Fonts: Outfit & Inter), glassmorphism effects, and carefully crafted card layouts.
*   **📂 Category Preferences:** Personalize your news feed by selecting your favorite topics during onboarding or anytime via the settings tab.
*   **🔍 Search & Discover:** Search for specific news articles globally.
*   **🔖 Bookmarking:** Save your favorite articles locally to read them later.
*   **👓 Accessibility:** Adjust the font size of the article body for comfortable reading using an intuitive bottom sheet slider.
*   **🌐 In-App Browser:** Read full articles directly within the app without switching to external browsers.

## 🏗️ Architecture & Technologies

This app follows **Clean Architecture** (Presentation, Domain, and Data layers) for high scalability and maintainability.

*   **State Management:** `flutter_bloc` (Cubit)
*   **Dependency Injection:** `get_it`
*   **Routing:** `go_router` for deep linking and declarative navigation.
*   **Networking:** `dio` and `retrofit` for structured API requests.
*   **Local Storage:** `get_storage` for saving preferences, read articles, and bookmarks.
*   **Image Caching:** `cached_network_image`
*   **Environment Variables:** `flutter_dotenv`

## 🚀 Getting Started

### Prerequisites

*   Flutter SDK (latest stable version)
*   An API Key from [NewsAPI.org](https://newsapi.org/)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/OmerMecidli/news_reader.git
   cd news_reader
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Code Generation:**
   Generate the required files for `retrofit` and JSON serialization:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Environment Setup:**
   Create a `.env` file in the root directory of the project and add your NewsAPI key:
   ```env
   NEWS_API_KEY=your_api_key_here
   ```

5. **Run the App:**
   ```bash
   flutter run
   ```

## 📂 Project Structure

```
lib/
├── core/             # Core utilities, error handling, dependency injection, and routing
├── data/             # Models, API services (Retrofit), and repository implementations
├── domain/           # Entities, abstract repositories, and use cases
└── presentation/     # UI layer
    ├── cubit/        # State management (Bloc/Cubit)
    ├── pages/        # Application screens (Home, Search, Details, etc.)
    └── widgets/      # Highly reusable UI components (NewsCards, Badges, EmptyStates)
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
