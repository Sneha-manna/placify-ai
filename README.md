<h1 align="center">Placify AI 🚀</h1>

<p align="center">
  <strong>An AI-powered placement and job preparation mobile app built with Flutter.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-%2302569B.svg?logo=Flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-%230175C2.svg?logo=Dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Firebase-%23FFCA28.svg?logo=Firebase&logoColor=white" alt="Firebase" />
  <img src="https://img.shields.io/badge/Gemini_AI-%238E75B2.svg?logo=google&logoColor=white" alt="Gemini AI" />
  <img src="https://img.shields.io/badge/Status-Active_Development-success" alt="Status" />
</p>

---

## 📌 Overview

**Placify AI** is a comprehensive job placement assistant that leverages the power of Artificial Intelligence (Google Gemini) to help students and professionals land their dream jobs. From generating ATS-friendly resumes to tracking applications and practicing for interviews, Placify AI is an all-in-one career companion.

> **Note:** This project is currently in **Active Development**. Features and UI are subject to rapid iteration and improvement.

## ✨ Key Features

- **📄 AI Resume Builder:** Create ATS-friendly PDF resumes. Automatically generate bullet points, role descriptions, and evaluate ATS scores using Gemini AI.
- **📊 Job Tracker:** Organize job applications across multiple stages (Applied, Interviewing, Offered, Rejected).
- **🎙️ Interview Practice:** 
  - **Elevator Pitch:** Generate a personalized 60-second intro.
  - **HR & Technical Rounds (Coming Soon):** Mock interviews with AI-driven feedback.
- **☁️ Cloud Sync:** Securely save resumes and application data using Firebase Firestore and Storage.

## 🛠️ Tech Stack

- **Frontend:** [Flutter](https://flutter.dev/) (Dart)
- **State Management:** [Riverpod](https://riverpod.dev/) (`flutter_riverpod`, `riverpod_generator`)
- **Navigation:** [GoRouter](https://pub.dev/packages/go_router)
- **Backend/Backend-as-a-Service:** [Firebase](https://firebase.google.com/) (Auth, Firestore, Cloud Storage)
- **AI Integration:** [Google Generative AI](https://pub.dev/packages/google_generative_ai) (Gemini 1.5 Flash)
- **PDF Generation:** [pdf](https://pub.dev/packages/pdf) & [printing](https://pub.dev/packages/printing)

## 📂 Project Structure

The project follows a feature-first architectural pattern combined with Domain-Driven Design (DDD) principles:

```text
lib/
├── core/                   # Core configurations, theme, and global providers
│   ├── providers/
│   └── theme/
├── features/               # Independent feature modules
│   ├── interview/          # Interview preparation screens and logic
│   ├── jobs/               # Application tracking and job list
│   └── resume_builder/     # Resume generation, PDF rendering, and AI enhancements
├── services/               # External service integrations
│   ├── ai/                 # Gemini API service definitions
│   └── firebase/           # Firebase initialization and wrappers
├── app.dart                # Main application widget and routing setup
└── main.dart               # Entry point
```

## 🚀 How to Run

Follow these steps to run the application locally:

### 1. Prerequisites
- Install [Flutter SDK](https://docs.flutter.dev/get-started/install) (Ensure versions `^3.2.0` or higher).
- Install the [Firebase CLI](https://firebase.google.com/docs/cli) and login.

### 2. Clone and Install Dependencies
```bash
git clone https://github.com/yourusername/placify_ai.git
cd placify_ai
flutter pub get
```

### 3. Environment Setup
1. Create a `.env` file in the root directory.
2. Add your Gemini API Key:
   ```env
   GEMINI_API_KEY=your_gemini_api_key_here
   ```

### 4. Firebase Configuration
Since the app uses Firebase, configure your project using FlutterFire:
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
*(This will generate the necessary `firebase_options.dart` file inside your `lib` directory).*

### 5. Run the App
```bash
flutter run
```

---

<p align="center">Built with ❤️ for job seekers everywhere.</p>
