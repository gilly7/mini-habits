# Mini Habits

A cross-platform Flutter app to help users build life-changing routines through tiny, actionable habits (≤60 seconds) repeated 200–500 times. 

## Features
- Onboarding with motivational quotes
- Add, edit, and delete mini-habits (with validation)
- Daily tracking and streaks
- Progress visualization (charts)
- Reminders and notifications
- Motivational quotes and tips
- Habit library with suggestions
- Settings: dark mode, export, custom rep targets
- Analytics and milestones

## Tech Stack
- Flutter (Dart)
- provider (state management)
- shared_preferences (local storage)
- fl_chart (charts)
- flutter_local_notifications (reminders)

## Structure
- `lib/models` – Data models
- `lib/providers` – State management
- `lib/screens` – UI screens
- `lib/widgets` – Reusable widgets
- `lib/utils` – Utilities (theming, helpers)
- `assets/` – Images, quotes, etc.

## Getting Started
1. Install Flutter SDK
2. Run `flutter pub get`
3. Run `flutter run`

## Best Practices
- Modular folder structure
- Accessibility (large text, color contrast)
- Theming (light/dark)
- Local-only MVP (expandable to cloud sync)

---

This scaffold is ready for further feature development and UI polish.
