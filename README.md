# Flutter Multi-Screen Application Development

## Student Information

| Field | Details |
|-------|---------|
| **Student Name** | Muhammad Hamza Tariq |
| **Student ID** | SE221078 |
| **Course** | Mobile Application Development |
| **Course Code** | SE-4308-CS-252-BS-SE-8A |
| **University** | DHA Suffa University |
| **Semester** | Spring 2026 |
| **Branch** | `feature/offline-cache-and-state-manangement` |

---

## Project Description

A complete multi-screen Flutter application featuring authentication, full CRUD API integration with JSONPlaceholder, **offline-first architecture** using SQLite local caching, Provider state management, and the Repository pattern.

---

## Tools & Packages Used

| Package | Purpose |
|---------|---------|
| `http` | REST API calls to JSONPlaceholder |
| `provider` | State management (replaces setState) |
| `sqflite` | Local SQLite database for offline storage |
| `path` | Database file path handling |

---

## Architecture
- **Service Layer** (`course_service.dart`): Only handles HTTP requests (GET, POST, PUT, DELETE) to JSONPlaceholder. No business logic.
- **Local DB Layer** (`db_helper.dart`): SQLite operations (insert, read, update, delete) for offline caching.
- **Repository Layer** (`course_repository.dart`): Single source of truth. Checks internet connectivity — if online, fetches from API and caches to SQLite; if offline, reads from local SQLite.
- **Provider Layer** (`course_provider.dart`): Manages UI state (loading, success, error, empty) and exposes data + actions to UI using `ChangeNotifier`.
- **UI Layer** (`courses_screen.dart`): Uses `Consumer<CourseProvider>` to rebuild reactively. No direct API or DB calls — fully separated from business logic.

---

## Offline & State Management Approach

**Offline Support:**
On every successful API fetch, course data is saved into a local SQLite database via `DBHelper`. When the app detects no internet connection, the Repository automatically falls back to reading from SQLite, so the app remains usable offline with the last synced data. Once connectivity returns, the next fetch re-syncs fresh data from the API and updates the local cache.

**State Management (Provider):**
`CourseProvider` extends `ChangeNotifier` and manages all UI-relevant state (`loading`, `success`, `error`, `empty`) in one place, replacing manual `setState`. The UI listens via `Consumer<CourseProvider>` and rebuilds only when state changes — keeping UI and business logic fully separated.

**Optimistic UI Updates:**
On Update and Delete actions, the UI updates immediately (item edited/removed instantly) before the API call completes. If the API call fails, the change is rolled back automatically and an error message is shown — keeping the app feeling fast and responsive.

---

## CRUD + Offline Behavior

| Operation | Online | Offline |
|-----------|--------|---------|
| Read | Fetch from API, cache to SQLite | Load from SQLite cache |
| Create | POST to API, save to SQLite | Blocked with error message |
| Update | PUT to API, optimistic UI update, update SQLite | Blocked with error message |
| Delete | DELETE to API, optimistic UI update, update SQLite | Blocked with error message |

---

## UX Improvements

- ✅ Pull-to-refresh on course list
- ✅ Search/filter courses by title (real-time)
- ✅ Empty state UI (no courses found)
- ✅ Loading indicators
- ✅ Optimistic updates with rollback on failure

---

## Screenshots

### 1. Register Screen
![Register Screen](screenshots/register.png)

### 2. Login Screen
![Login Screen](screenshots/login.png)

### 3. Dashboard Screen
![Dashboard Screen](screenshots/dashboard.png)

### 4. API Courses — List (CRUD + Offline Cache)
![Courses List](screenshots/courses_list.png)

### 5. Add Course
![Add Course](screenshots/add_course.png)

### 6. Search/Filter Courses
![Search Courses](screenshots/courses_search.png)

---

## Project Structure
---

## Getting Started

```bash
git clone https://github.com/HamzaTariq03/assignment-1.git
cd assignment-1
git checkout feature/offline-cache-and-state-manangement
flutter pub get
flutter run
```
