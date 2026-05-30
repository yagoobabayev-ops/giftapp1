# GiftApp

Flutter app scaffold using Clean Architecture with Firebase Auth, Firestore, OpenAI API, and RevenueCat.

The current branch is configured for MVP mode:

- App startup does not initialize Firebase.
- App startup does not initialize Firestore.
- OpenAI integration remains active for gift idea generation.
- Gift history is stored locally with `shared_preferences`.
- Firebase Auth and Firestore files remain in the architecture for later production mode.

## Setup

1. Install Flutter and ensure `flutter --version` works.
2. Run `flutter pub get`.
3. Optional for future production mode: configure Firebase with FlutterFire:
   ```sh
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
4. Copy `.env.example` to `.env` and fill in API keys.
5. Add RevenueCat products and entitlements in the RevenueCat dashboard.

## Architecture

```text
lib/
  core/                  app-wide config, local preferences, DI, routing, theme, errors
  features/
    auth/                Firebase Auth feature
    splash/              MVP launch screen
    onboarding/          MVP first-run onboarding
    gifts/               local history + OpenAI gift ideas feature
    paywall/             RevenueCat subscriptions feature
  shared/                reusable widgets and UI helpers
```

Each feature follows:

```text
data/          external services, DTOs, repository implementations
domain/        entities, repository contracts, use cases
presentation/  pages and state providers/controllers
```
