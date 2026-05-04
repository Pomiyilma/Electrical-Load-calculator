# ⚡ Electrical Load Calculator

This project is a modern and fully functional Flutter mobile application built for **Electrical Engineering** students and professionals.

---

## Features

- Real-time electrical load calculation (Power, Energy, Cost)
- Clean and modern Material 3 UI
- **Full Amharic (አማርኛ) + English** language support with manual toggle button
- Persistent calculation history using SharedPreferences
- Input validation and user-friendly error handling
- Responsive design

---

## Project Purpose

This app was developed as a mini-project to demonstrate practical application of:
- Electrical Engineering concepts (P = V × I, energy consumption)
- Clean Flutter Architecture
- State Management
- Internationalization (Localization)
- Local data persistence

---

## Key Functionalities

- **Calculator Screen**: Input appliance details and get instant results
- **History Screen**: View all previous calculations with dates
- **Language Toggle**: Switch between English and Amharic directly from AppBar (`አማ` / `En`)
- **Result Card**: Beautiful display of Power, Daily & Monthly Energy, and Estimated Cost

---

## Tech Stack and Concepts

- **Flutter** + **Dart**
- **State Management**: `setState()`
- **Localization**: `flutter_localizations` + ARB files
- **Local Storage**: `shared_preferences`
- **Architecture**: Separation of Concerns (Models, Screens, Services, Widgets)

---

## Project Structure

```bash
lib/
├── main.dart
├── models/
│   └── load_record.dart
├── screens/
│   ├── calculator_screen.dart
│   └── history_screen.dart
├── services/
│   ├── load_calculator_service.dart
│   └── storage_service.dart
├── widgets/
│   └── result_card.dart
├── l10n/                  # Localization files (English + Amharic)
    ├── app_en.arb
    └── app_am.arb