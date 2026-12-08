# 🎨 Art Scanner

<p align="center">
  <img src="assets/images/logo.jpg" width="160" alt="Art Scanner Logo" />
</p>

<h3 align="center">Explore Art. Understand Creativity. Discover Inspiration.</h3>

<p align="center">
  An AI-powered Flutter application that brings art analysis, visual intelligence, and creative inspiration together using Google Gemini.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Framework-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-Language-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Google-Gemini%202.0%20Flash-8E75B2?style=for-the-badge&logo=googlegemini&logoColor=white" />
  <img src="https://img.shields.io/badge/Platform-Flutter-02569B?style=for-the-badge" />
</p>

<p align="center">
  <a href="#-overview">Overview</a> •
  <a href="#-features">Features</a> •
  <a href="#-technology-stack">Tech Stack</a> •
  <a href="#-getting-started">Installation</a> •
  <a href="#-configuration">Configuration</a>
</p>

---

## ✨ Overview

**Art Scanner** is an AI-powered mobile application designed to help users explore, understand, and interact with the world of visual art.

By combining Flutter with Google's Gemini AI, the application analyzes uploaded artwork, provides art-related insights, and offers an interactive AI assistant to help users discover creative ideas.

Whether you are an art enthusiast, a student, or someone looking for creative inspiration, Art Scanner provides an intelligent and accessible way to explore art.

## 🚀 Features

### 🖼️ AI-Powered Artwork Analysis
- Analyze artwork using Google's Gemini AI.
- Generate detailed art-related descriptions and insights.
- Identify and interpret artistic styles and visual elements.
- Detect non-painting images and handle them separately.

### 🤖 AI Creative Assistant
- Interactive AI-powered chat experience.
- Get creative ideas and drawing inspiration.
- Ask questions and explore artistic concepts.
- Maintain conversation context during interactions.

### 🌍 Multilingual Experience

Art Scanner supports four interface and AI interaction languages:

| Language | Code |
|---|---|
| English | `en` |
| Persian | `fa` |
| Russian | `ru` |
| Chinese | `zh` |

### 📷 Image Input & Processing
- Select images from the device gallery.
- Capture images using the camera.
- Automatically resize and compress images.
- Optimize image payloads before AI analysis.

### 🎨 User Experience
- Dark-themed interface.
- Animated splash screen.
- Google Fonts integration.
- Interactive UI elements and animations.
- Persistent user preferences using local storage.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform UI framework |
| Dart | Application development |
| Google Gemini 2.0 Flash | AI-powered image analysis and chat |
| HTTP | API communication |
| Image Picker | Image selection |
| Camera | Camera integration |
| Image | Image processing and compression |
| Shared Preferences | Local preference and API key storage |
| Google Fonts | Typography |
| Animated Background | UI animations |
| Flutter Spinkit | Loading animations |
| URL Launcher | External URL handling |

---

## 📂 Project Structure

```text
art_scanner/
│
├── android/                  # Android platform configuration
├── ios/                      # iOS platform configuration
├── linux/                    # Linux platform configuration
├── macos/                    # macOS platform configuration
├── windows/                  # Windows platform configuration
├── web/                      # Web platform configuration
│
├── assets/
│   ├── images/
│   │   └── logo.jpg
│   └── robot_wave.gif
│
├── lib/
│   ├── main.dart
│   ├── camera_screen.dart
│   ├── image_preprocessor.dart
│   ├── art_style_classifier.dart
│   └── model_service.dart
│
├── test/
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

---

## ⚙️ Getting Started

Follow these steps to run Art Scanner locally.

### Prerequisites

Make sure you have the following installed:

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Dart SDK](https://dart.dev/get-dart)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/)
- An Android emulator or physical device

### 1. Clone the Repository

```bash
git clone https://github.com/N0CTURNEE/art_scanner.app.git
```

### 2. Navigate to the Project

```bash
cd art_scanner.app
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the Application

```bash
flutter run
```

---

## 🔑 Configuration

Art Scanner uses the Google Gemini API for AI-powered functionality.

You need a Gemini API key to use image analysis and AI chat.

### Get Your API Key

1. Visit [Google AI Studio](https://aistudio.google.com/apikey).
2. Create or obtain your Gemini API key.
3. Launch Art Scanner.
4. Open the application settings.
5. Enter your API key and save it.

The application stores the key locally using Shared Preferences.

> **Security Note:** The current application architecture stores the API key on the client device. For production deployments, consider moving API requests behind a secure backend to avoid exposing API credentials.

---

## 🧠 How It Works

```text
        User
         │
         ▼
   Select an Artwork
         │
         ▼
   Image Processing
   Resize & Compress
         │
         ▼
    Google Gemini API
         │
         ▼
    AI Interpretation
         │
         ▼
  Artistic Insights & Results
```

---

## 🔒 Privacy & API Usage

- Images selected for AI analysis are sent to Google's Gemini API.
- API credentials are stored locally on the device.
- No API key is intentionally hardcoded in the source code.
- Review Google's API policies before using the application with sensitive images.

---

## 🗺️ Roadmap

Potential future improvements:

- [ ] Enhanced art style recognition.
- [ ] Artwork analysis history.
- [ ] Save and organize analyzed artworks.
- [ ] More detailed artistic reports.
- [ ] Improved AI conversation experience.
- [ ] Expanded language support.
- [ ] Backend-based API key management.
- [ ] More advanced image recognition capabilities.

---

## 🤝 Contributing

Contributions, suggestions, and improvements are welcome.

If you find a bug or have an idea for a new feature, feel free to open an issue or submit a pull request.

1. Fork the repository.
2. Create a feature branch.
3. Commit your changes.
4. Push your branch.
5. Open a Pull Request.

---

## 📄 License

This project is distributed under the **MIT License**.

See the [LICENSE](LICENSE) file for more information.

---

<p align="center">
  <b>Art Scanner</b>
  <br />
  <sub>Where Artificial Intelligence Meets Artistic Creativity.</sub>
  <br /><br />
  ⭐ If you find this project interesting, consider giving it a star!
</p>
