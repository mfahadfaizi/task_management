# Task Management App

A simple, clean, and easy-to-understand Task Management app built with Flutter.

## Features
- **Login:** Secure access using DummyJSON API.
- **Task List:** View your tasks with infinite scrolling (pagination).
- **CRUD Operations:** Add, update (toggle completion), and delete tasks.
- **Caching:** Tasks and login session are saved locally using **GetStorage** for offline access.

## Project Structure
- `lib/models/`: Data objects (Task).
- `lib/services/`: API calls and Local Storage logic.
- `lib/logic/`: App logic and state management using Cubits.
- `lib/widgets/`: Reusable building blocks (Buttons, Inputs, Cards).
- `lib/screens/`: Main app screens.

## How to Run
1. Ensure you have Flutter installed.
2. Run `flutter pub get` to install dependencies.
3. Use `flutter run` to launch the app.

## Login Credentials
Use the following test account from DummyJSON:
- **Username:** `emilys`
- **Password:** `emilyspass`

## Design Philosophy
This app is designed to be neat and simple:
- No complex functions.
- No light/dark mode switching.
- Reusable widget classes instead of methods.
- Clean code that even a 10-year-old could follow!
