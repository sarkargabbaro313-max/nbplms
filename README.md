# New Beacon Higher Secondary School and Degree College Gilgit LMS - Learning Management System

A modern mobile Learning Management System built with Flutter and Firebase.

## Features

- User Authentication (Student & Teacher)
- Personalized Dashboard
- Course Management
- Assignments & Submissions
- Quizzes & Exams
- Real-time Notifications
- Discussion/Chat
- Profile Management
- Admin Panel (Web)

## Tech Stack

- **Frontend**: Flutter (Material 3)
- **Backend**: Firebase (Auth, Firestore, Storage, Messaging)
- **State Management**: Provider
- **Navigation**: Go Router

## Setup Instructions

### Prerequisites

- Flutter SDK (3.8.1+)
- Firebase CLI
- Android Studio / Xcode

### 1. Clone the Repository

```bash
git clone <repository-url>
cd lms_nbps
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Firebase Setup

1. Create a Firebase project at https://console.firebase.google.com/
2. Enable Authentication, Firestore, Storage, and Cloud Messaging
3. Add Android/iOS apps to your Firebase project
4. Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
5. Place them in `android/app/` and `ios/Runner/` respectively
6. Run `flutterfire configure` to generate `firebase_options.dart`

### 4. Configure Firebase Options

Update `lib/firebase_options.dart` with your Firebase config values.

### 5. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── core/                 # Core utilities, themes, providers
├── data/                 # Data layer (repositories, models)
├── domain/               # Domain layer (entities, use cases)
├── features/             # Feature modules
│   ├── auth/            # Authentication
│   ├── dashboard/       # Dashboard
│   ├── courses/         # Course management
│   ├── assignments/     # Assignments
│   ├── quizzes/         # Quizzes
│   ├── notifications/   # Notifications
│   ├── chat/            # Chat/Discussion
│   ├── profile/         # Profile management
│   └── admin/           # Admin panel
└── presentation/        # Shared UI components
```

## Database Schema (Firestore)

### Users Collection
```json
{
  "uid": "string",
  "email": "string",
  "role": "student|teacher|admin",
  "name": "string",
  "studentId": "string", // for students
  "courses": ["courseId"],
  "createdAt": "timestamp"
}
```

### Courses Collection
```json
{
  "id": "string",
  "title": "string",
  "description": "string",
  "instructor": "userId",
  "students": ["userId"],
  "content": [
    {
      "type": "video|pdf|slide",
      "title": "string",
      "url": "string"
    }
  ],
  "assignments": ["assignmentId"],
  "quizzes": ["quizId"]
}
```

### Assignments Collection
```json
{
  "id": "string",
  "courseId": "string",
  "title": "string",
  "description": "string",
  "dueDate": "timestamp",
  "submissions": [
    {
      "studentId": "userId",
      "fileUrl": "string",
      "submittedAt": "timestamp",
      "grade": "number",
      "feedback": "string"
    }
  ]
}
```

### Quizzes Collection
```json
{
  "id": "string",
  "courseId": "string",
  "title": "string",
  "questions": [
    {
      "question": "string",
      "options": ["string"],
      "correctAnswer": "number",
      "type": "mcq|descriptive"
    }
  ],
  "duration": "number", // minutes
  "attempts": [
    {
      "studentId": "userId",
      "answers": ["string"],
      "score": "number",
      "submittedAt": "timestamp"
    }
  ]
}
```

## Contributing

1. Follow the clean architecture principles
2. Use Provider for state management
3. Write tests for business logic
4. Follow Material 3 design guidelines

## License

MIT License
