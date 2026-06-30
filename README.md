# Firestore Todo App (CRUD + Authentication)

A Flutter to-do list app backed by Firebase Firestore for data storage and Firebase Authentication for sign in / sign up. Built as a breakout room CRUD activity.

---

## What's in this repo

```
lib/
  main.dart                  ← Firebase init + auth-state routing
  services/
    todo_service.dart        ← Firestore CRUD (create, read, update, delete)
    auth_service.dart        ← Sign up, sign in, sign out
  screens/
    login_screen.dart        ← Sign in / sign up UI
    todo_screens.dart        ← Todo list UI (add, edit, toggle, delete)
```

---

## What was included in the starter code

The breakout room starter code provided:
- `main.dart` with Firebase initialization already wired, missing only the import for `todo_service.dart`
- `todo_screens.dart` (originally `TodoList`) with the full UI already built — text field, add button, `StreamBuilder`, list rendering, edit dialog, snackbars — but every Firestore call was left as a comment for students to fill in (e.g. `// STUDENT: Call TodoService.addTodo here`)
- `todo_service.dart` (`TodoService` class) with every method signature defined but throwing `Exception('Students: Implement ___ function!')` as a placeholder, plus example code commented out below each one

**What was implemented to complete the activity:**
- `addTodo`, `getTodosStream`, `toggleTodo`, `updateTodo`, `deleteTodo`, `deleteCompletedTodos` in `todo_service.dart` — replacing the placeholder exceptions with real Firestore calls, each wrapped in try/catch
- Wired every `TodoService` call into `todo_screens.dart` where the `// STUDENT:` comments indicated
- `updateTodo` was extended with an optional `completed` parameter so the edit dialog can update both task text and completion status in one call

**What was added beyond the starter code:**
- `auth_service.dart` — a full Firebase Authentication layer (sign up, sign in, sign out, auth state stream)
- `login_screen.dart` — a sign in / sign up screen
- `main.dart` updated to route between `LoginScreen` and `TodoList` based on auth state, and `todo_screens.dart` got a sign-out button and a "Completed" checkbox in the edit dialog

---

## First-Time Setup

### 1. Clone the repo
```bash
git clone https://github.com/cedrick13bienvenue/todo-list.git
cd todo-list
```

### 2. Install Flutter dependencies
```bash
flutter pub get
```

### 3. Create your own Firebase project
This repo does not include `lib/firebase_options.dart` — it's gitignored because Firebase config is per-developer. You need your own Firebase project:

1. Go to [console.firebase.google.com](https://console.firebase.google.com) → **Add project**
2. Once created, go to **Firestore Database** → **Create database** → **Start in test mode** → **Enable**
3. Go to **Build → Authentication** → **Get started** → **Sign-in method** tab → enable **Email/Password**

### 4. Install the FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

### 5. Connect this project to your Firebase project
```bash
flutterfire configure
```
- Select your Firebase project from the list
- Select **web** as the platform (or whichever platforms you intend to run)
- This generates `lib/firebase_options.dart` automatically

### 6. Run the app
```bash
flutter run -d chrome
```

You'll land on a Sign In / Sign Up screen. Create an account, and you'll be taken to your to-do list.

### 7. Verify it's working
Open your Firebase console → **Firestore Database → Data**. Add a task in the app — a `todos` collection should appear with your task inside, updating in real time.

---

## Key Concepts Used

| Concept | Where |
|---|---|
| Real-time data sync | `StreamBuilder` + `getTodosStream()` in `todo_screens.dart` |
| Auth-gated routing | `StreamBuilder<User?>` in `main.dart` |
| Batched writes | `deleteCompletedTodos()` in `todo_service.dart` |
| Optional named parameters | `updateTodo(id, task, {bool? completed})` |
| Server-side timestamps | `FieldValue.serverTimestamp()` for `timestamp` / `updatedAt` |
