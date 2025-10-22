# taskoflagran

A small Flutter demo app that shows a user list and a simple edit flow using BLoC.

## Features
- Displays a list of users (sample JSON data defined inside the bloc).
- Edit a user's details via a dedicated edit page.
- State management with a simple BLoC: load and edit user events.

## Quick start

Prerequisites:
- Flutter SDK installed (stable)
- An editor (VS Code, Android Studio) and a connected device or emulator

Get dependencies and run:
```bash
flutter pub get
flutter run
```

## Project structure (key files)

- [lib/main.dart](lib/main.dart) — app entry (wires up the app).
- [lib/data/models/user_model.dart](lib/data/models/user_model.dart) — contains the [`UserModel`](lib/data/models/user_model.dart) data class.
- [lib/presentation/bloc/user_bloc.dart](lib/presentation/bloc/user_bloc.dart) — the BLoC implementation: [`UserBloc`](lib/presentation/bloc/user_bloc.dart). Sample user JSON is loaded in `_onLoadUsers` and edits are applied in `_onEditUser`.
- [lib/presentation/bloc/user_event.dart](lib/presentation/bloc/user_event.dart) — events: [`LoadUsers`](lib/presentation/bloc/user_event.dart) and [`EditUser`](lib/presentation/bloc/user_event.dart).
- [lib/presentation/bloc/user_state.dart](lib/presentation/bloc/user_state.dart) — states used by the BLoC (e.g. [`UserLoaded`](lib/presentation/bloc/user_state.dart)).
- [lib/presentation/pages/user_list_page.dart](lib/presentation/pages/user_list_page.dart) — UI showing the list and edit button (`UserListPage`), navigates to edit page and dispatches [`EditUser`](lib/presentation/bloc/user_event.dart).
- [lib/presentation/pages/edit_user_page.dart](lib/presentation/pages/edit_user_page.dart) — edit form (`EditUserPage`) that returns an updated [`UserModel`](lib/data/models/user_model.dart) to the caller.

## How editing works (flow)
1. `UserListPage` displays users from the BLoC state (`UserLoaded`) — see [`lib/presentation/pages/user_list_page.dart`](lib/presentation/pages/user_list_page.dart).
2. Tapping edit opens [`EditUserPage`](lib/presentation/pages/edit_user_page.dart) with the selected [`UserModel`](lib/data/models/user_model.dart).
3. After saving, the edit page returns the updated `UserModel`. `UserListPage` dispatches an [`EditUser`](lib/presentation/bloc/user_event.dart) event to [`UserBloc`](lib/presentation/bloc/user_bloc.dart) to update state.

## Notes & next steps
- Current data is in-memory sample JSON inside [`UserBloc._onLoadUsers`](lib/presentation/bloc/user_bloc.dart). Add persistence (local DB or API) if needed.
- Consider adding unit/widget tests and form validation for editing.

## References (files & symbols)
- [`UserModel`](lib/data/models/user_model.dart)
- [`UserBloc`](lib/presentation/bloc/user_bloc.dart)
- [`LoadUsers`](lib/presentation/bloc/user_event.dart)
- [`EditUser`](lib/presentation/bloc/user_event.dart)
- [`UserLoaded`](lib/presentation/bloc/user_state.dart)
- [lib/main.dart](lib/main.dart)
- [lib/presentation/pages/user_list_page.dart](lib/presentation/pages/user_list_page.dart)
- [lib/presentation/pages/edit_user_page.dart](lib/presentation/pages/edit_user_page.dart)
