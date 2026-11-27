# Exam Schedule App

A Flutter application for displaying and managing an exam schedule.

## Student Information
- **Index Number:** 232017
- **Technology:** Flutter / Dart

## Features
- Displays a list of 10 exams.
- Shows the subject, date, time, and exam rooms.
- Sorts exams chronologically.
- Uses Card widgets to display exams.
- Displays the total number of exams using a Badge.
- Uses different colors for past and upcoming exams.
- Includes relevant icons.
- Provides a detailed screen for each exam.
- Calculates the remaining time until each exam.
- Uses hardcoded exam data.

## Project Structure

```text
lib/
├── main.dart
├── models/
│   └── exam.dart
├── screens/
│   ├── home_screen.dart
│   └── exam_detail_screen.dart
└── widgets/
    └── exam_card.dart

screenshots/
├── home-screen.png
└── details-screen.png
```

## Screenshots

### Home Screen
![Home Screen](screenshots/home-screen.png)

### Exam Details
![Exam Details](screenshots/details-screen.png)

## How to Run

1. Install Flutter SDK.
2. Clone this repository.
3. Open the project folder in VS Code.
4. Run:

```bash
flutter pub get
flutter run -d chrome
```

## Technologies Used
- Flutter
- Dart
- Material Design