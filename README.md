# Todo App (Flutter + Hive + Bloc)

A cross-platform **offline-capable** Todo application built with **Flutter**,
using **Hive** for local persistence and **Bloc** for predictable state management.

## Features

- Add, update, and delete tasks
- Dark/Light theme toggle (saved with SharedPreferences)
- Offline-first local storage using Hive
- Smooth UI with Bloc state management

## Tech Stack

| Technology             | Purpose              |
| ---------------------- | -------------------- |
| **Flutter**            | Cross-platform UI    |
| **Hive**               | Local NoSQL database |
| **flutter_bloc**       | State management     |
| **shared_preferences** | Theme persistence    |

## Folder Structure

```
lib/
 ├─ blocs/
 │   ├─ task/      # TaskBloc, events, states
 │   └─ theme/     # ThemeCubit
 ├─ models/        # Task model & Hive adapter
 ├─ screens/       # HomeScreen, AddTaskScreen
 └─ widgets/       # TaskTile
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.x)
- Dart (>=3.x)

### 1️ Clone the Repository

```bash
git clone https://github.com/<your-username>/todo_app.git
cd todo_app
```

### 2️ Install Dependencies

```bash
flutter pub get
```

### 3️ Generate Hive Adapters

```bash
flutter packages pub run build_runner build
```

### 4️ Run the App

```bash
flutter run
```

## Running Tests

```bash
flutter test
```

## Build for Release

Android:

```bash
flutter build apk --release
```

iOS:

```bash
flutter build ios --release
```

Web:

```bash
flutter build web --release
```

Desktop (example for Windows):

```bash
flutter build windows --release
```

## Architecture

- **Bloc pattern** for predictable, testable state management.
- **Hive** for lightweight, fast local database.
- **SharedPreferences** to persist user theme choice.

## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/YourFeature`
3. Commit your changes: `git commit -m "feat: add YourFeature"`
4. Push to the branch: `git push origin feature/YourFeature`
5. Open a Pull Request

## 📜 License

This project is licensed under the [MIT License](LICENSE).

## Author

**Shami Alam**

- GitHub: https://github.com/shamian84
- LinkedIn: https://www.linkedin.com/in/shami-alam-6174882bb/
