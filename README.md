# Task Manager

A small Flutter and Dart task-list app for practising stateful widgets and basic list operations.

## Features

- Add a task using the text field.
- Mark tasks as completed or incomplete with a checkbox.
- Show completed tasks with strikethrough text.
- Delete a task from the list.

## How it works

Task titles and completion states are held in in-memory lists inside the main screen. The app does not currently use a database, account system, or remote API, so tasks are reset when the application is restarted.

## Built with

- Flutter
- Dart
- Material widgets

## Run locally

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Clone this repository and open its root directory.
3. Run:

   ```bash
   flutter pub get
   flutter run
   ```

## Main source

- `lib/main.dart` — task input, in-memory task state, completion toggling, list rendering, and deletion.

## Project status

This is a beginner-friendly practice project demonstrating Flutter state updates and dynamic list rendering. Persistent storage and advanced task features are not implemented.
