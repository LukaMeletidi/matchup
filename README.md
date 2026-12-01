# MatchUp

MatchUp is a mobile app to organize and join padel matches. A player creates a match, others join it, and everyone sees who is playing and how many seats are left.

I built it as a portfolio project to practice Flutter with a real backend, state management, and security rules.

<p>
  <img src="docs/screenshots/login-ka.png" width="32%" alt="Login screen in Georgian" />
  <img src="docs/screenshots/home-light.png" width="32%" alt="Home screen, light theme" />
  <img src="docs/screenshots/home-dark.png" width="32%" alt="Home screen, dark theme" />
</p>
<p>
  <img src="docs/screenshots/details.png" width="32%" alt="Match details" />
  <img src="docs/screenshots/create-match.png" width="32%" alt="Create match" />
  <img src="docs/screenshots/filters.png" width="32%" alt="Filters" />
</p>

## Features

- Sign up and log in with email and password, with a nickname
- Create a match: title, venue, date and time, format (sets or tournament), kind (friendly or ranked), price per player
- Home feed with a week strip to pick a day
- Tabs: Public, My matches, and History (past matches you played)
- Filters by kind and format, with a badge that shows how many are active
- Match cards with player avatars, free seats, organizer, and price
- Join and leave a match, with a safe transaction so a full match cannot be overbooked
- Match details screen with a small court view
- Georgian and English, with a language switch that is saved on the device
- Light and dark theme, following the system setting

## Tech

- Flutter
- Riverpod 3 for state management
- go_router for navigation
- Firebase Auth and Cloud Firestore
- Firestore Security Rules, tested with the Firebase emulator
- Localization with ARB files (Georgian and English)
- shared_preferences to save the chosen language

## Project structure

The code is split by feature, and each feature has three layers:

```
lib/
  core/          shared code: router, theme, locale, Firebase setup
  features/
    auth/
    home/
    matches/
      data/          repositories (Firestore access)
      domain/        models and enums
      presentation/  screens, widgets, controllers
    profile/
  l10n/          translations
```

## Security

The Firebase API keys in `lib/firebase_options.dart` are public client identifiers. This is normal for Firebase apps, and GitHub may show them as detected secrets. They do not give access to the data by themselves.

The data is protected by Firestore Security Rules (`firestore.rules`). For example:

- Only signed-in users can read data
- A user can only create a profile for their own account
- A match can only be created with valid values, and the organizer must be the signed-in user
- When updating a match, only the player list can change: a user can add only themselves (up to the maximum) or remove only themselves, and the organizer cannot leave
- Nothing can be deleted from the client

The rules have 17 automated tests in `rules_tests/`.

## Run the app locally

You need Flutter, Node.js, and the Firebase CLI.

1. Install packages:

   ```
   flutter pub get
   ```

2. Start the Firebase emulators (Auth, Firestore, and the Emulator UI at http://localhost:4000) in a separate terminal:

   ```
   firebase emulators:start
   ```

3. Run the app:

   ```
   flutter run
   ```

In debug mode the app connects to the emulators automatically, so no real data is used. Emulator data is lost when you stop it.

## Tests

Flutter tests (34 tests: repositories, filters, tabs, locale):

```
flutter test
```

Security Rules tests (the emulator must be running):

```
cd rules_tests
npm install
npm test
```

GitHub Actions runs `flutter analyze` and `flutter test` on every pull request.

## Known limitations

- Seats follow the join order. There is no seat selection yet.
- The venue is a free text field, there is no venue list.
- "Ranked" and "Tournament" are labels for now. There are no ratings or brackets.
- The rules do not block joining or leaving a match that already started. The app hides the button for past matches, but the rules could check this too.

## Planned

- A venues collection with city and court filters
- Seat selection
- Run the rules tests in CI