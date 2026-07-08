# 🤖 Edge AI

**Edge AI** is a Flutter-based AI chatbot application that provides intelligent responses using the **Google Gemini API**. The project is being built from scratch as a portfolio project, with a focus on clean UI, Flutter fundamentals, and AI integration.

---

## 📱 Preview

<img src="assets/preview.png" width="300"/>

> *(Replace this with a screenshot of your app later.)*

---

## ✨ Features

- 🤖 AI-powered chatbot using Google Gemini API
- 💬 Beautiful chat interface
- 📄 Markdown rendering for AI responses
- 🧠 Intelligent question answering
- 📱 Responsive Flutter UI
- 🎨 Material Design
- ⚡ Fast and lightweight
- 🔄 Real-time AI responses
- 📋 Clean project structure

---

## 🛠️ Tech Stack

### Frontend
- Flutter
- Dart

### AI
- Google Gemini API

### Packages Used

```yaml
http
flutter_markdown
```

---

## 📂 Project Structure

```
lib/
│
├── models/
│   └── chat_message.dart
│
├── screens/
│   └── chat_screen.dart
│
├── services/
│   └── gemini_service.dart
│
└── main.dart
```

---

## 🚀 Getting Started

### Clone the repository

```bash
git clone https://github.com/Mausumi-k/Edge.git
```

Go into the project

```bash
cd Edge
```

Install packages

```bash
flutter pub get
```

Run the app

```bash
flutter run
```

---

## 🔑 API Setup

This project uses the **Google Gemini API**.

Create your own API key from **Google AI Studio**.

Replace

```dart
static const apiKey = "YOUR_API_KEY";
```

inside

```
lib/services/gemini_service.dart
```

with your own API key.

⚠️ Never commit your real API key to GitHub.

---

## 📸 Screenshots

### Home Screen

> Add screenshot here

---

### Chat Screen

> Add screenshot here

---

### AI Response

> Add screenshot here

---

## 🎯 Current Progress

### ✅ Week 1

- Flutter setup
- Android Emulator setup
- Home Screen
- Navigation
- Chat UI
- Local chatbot
- Gemini API integration
- Markdown rendering
- GitHub setup

---

## 🚧 Upcoming Features

- 💾 Save chat history
- 🌙 Dark mode
- 🎤 Voice input
- 🔊 Text-to-Speech
- 📋 Copy message
- 📂 Multiple chats
- 🧠 Local AI model support
- 📄 PDF summarization
- 🖼️ Image understanding
- 📷 OCR support
- ⚙️ Settings page
- 🎨 Theme customization

---

## 📈 Roadmap

- [x] Flutter setup
- [x] Build chat interface
- [x] Integrate Gemini API
- [x] Markdown support
- [ ] Chat history
- [ ] Voice assistant
- [ ] Offline AI model
- [ ] OCR
- [ ] Document chat
- [ ] Image analysis
- [ ] Deploy Android APK
