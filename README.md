# smart_bookmark

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A real-time Smart Bookmark Manager that allows users to securely save and manage bookmarks using Google authentication.

The application is built using Flutter for cross-platform development. Firebase Authentication is used for Google Sign-In. After successful authentication, the user's UID is used to create a unique document in Firestore. Each user's bookmarks are stored inside a subcollection under their UID, ensuring data privacy.

Firestore’s real-time snapshot streams are used to automatically update the bookmark list whenever data changes. The UI is designed using Material widgets with gradient backgrounds and custom card layouts. The web version of the Flutter app is built and deployed to Vercel.

FEATURES IMPLEMENTED

✔ Google OAuth Login
✔ Add Bookmark (Title + URL)
✔ Private Bookmarks per User
✔ Realtime Updates using Firestore Streams
✔ Delete Bookmark
✔ Gradient UI with Bookmark Style Cards
✔ Web Deployment on Vercel
✔ Version Control using GitHub

TECH STACK USED

Frontend: Flutter (Dart)
Backend & Database: Firebase Authentication, Cloud Firestore
Authentication: Google Sign-In
Deployment: Vercel (Flutter Web Build)
Tools: VS Code, GitHub
