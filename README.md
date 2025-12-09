Employee Self-Service (ESS) Attendance System
A Flutter-based mobile application designed to simplify daily employee check-in, check-out, attendance tracking, and workforce management using a clean and modern interface.

🚀 Overview

This application enables employees to mark attendance, track working hours, and view history with both live and manual check-in options.
It supports project-based activity selection and submitted-for attendance logging, making it suitable for office staff, field employees, and supervisors.

✨ Key Features

Check-In / Check-Out System
Automatic time tracking with live counter
Manual attendance entry when needed
Role-based Attendance
Self Attendance for employees
Employee Attendance for managers submitting on behalf of staff
Project & Activity Mapping
Select ongoing project and task before starting work
Attendance History
View previous logs with hours worked & location details
Local Storage Integration
Saves check-in state to resume after app restarts
Clean, Structured UI

Modern layout with easy navigation and clear call-to-action buttons

📱 Screens Included
Screen	Purpose
Initial Screen	Navigation based on whether a session is active
Check-In Screen	Self check-in and activity selection
Check-In Employee Screen	Submit attendance for other employees
Check-Out Screen	End session and save duration details


🧠 State Management

This app uses GetX for:
Reactive UI updates
Controller-based logic handling
Smooth navigation


🧩 Tech Stack
Technology	Usage
Flutter	UI development
Dart	Business logic
GetX	State management & navigation
SharedPreferences	Local data persistence
intl	Date & time formatting


📦 Installation & Setup

Make sure you have Flutter installed:
https://docs.flutter.dev/get-started/install

Then run:
flutter pub get
flutter run

📚 Further Resources
If you're new to Flutter, check out:
Write your first Flutter app
Flutter cookbook
Official Flutter documentation

🏁 Roadmap (Upcoming Enhancements)

Firebase backend for secure cloud attendance storage
GPS-based geofencing for location-restricted check-in
Admin dashboard for analytics and reporting
Face Recognition for biometric attendance
