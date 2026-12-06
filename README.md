# ElderCare Connect

![ElderCare Connect Poster](assets/images/eldercare_poster.png)

## Connecting generations through better care.

ElderCare Connect is a Flutter mobile application designed to help elderly people in Rwanda stay connected with their families and caregivers through daily well-being check-ins, family connections, caregiver coordination, and support workflows.

<p align="center">
  ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
  ![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
  ![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
  ![Firestore](https://img.shields.io/badge/Cloud_Firestore-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
</p>

<p align="center">
  ![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
  ![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
  ![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)
  ![Android](https://img.shields.io/badge/Android-34A853?style=for-the-badge&logo=android&logoColor=white)
</p>

[Features](#features) • [Demo](#application-demo) • [Screenshots](#screenshots) • [Technology](#technology-stack) • [Architecture](#architecture) • [Installation](#installation-and-setup) • [Download](#download)

---

## Table of Contents

- [Overview](#overview)
- [Problem Statement](#problem-statement)
- [Our Mission](#our-mission)
- [Application Demo](#application-demo)
- [Features](#features)
- [Screenshots](#screenshots)
- [Technology Stack](#technology-stack)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Installation and Setup](#installation-and-setup)
- [Firebase Configuration](#firebase-configuration)
- [Download](#download)
- [Testing and Quality Assurance](#testing-and-quality-assurance)
- [Security and Privacy](#security-and-privacy)
- [Future Improvements](#future-improvements)
- [Author](#author)

---

## Overview

ElderCare Connect is a mobile application developed to improve communication and coordination between elderly people, their family members, caregivers, and administrators.

As families become increasingly busy, maintaining regular communication with elderly relatives and coordinating their care can become challenging. Elderly people may also need assistance with everyday activities, regular well-being checks, and access to reliable support.

ElderCare Connect aims to address these challenges by bringing different participants in elderly care together through one mobile platform.

The application provides role-based experiences for:

- **Elder:** Access to personal care-related features, check-ins, schedules, and emergency contacts.
- **Family:** Tools for staying connected with elderly relatives and viewing their care-related information.
- **Caregiver:** Interfaces for managing assigned elders, care plans, and visits.
- **Administrator:** Management interfaces for users, caregivers, assignments, alerts, and reports.

## Problem Statement

Elderly people may experience challenges related to isolation, limited access to assistance, and inconsistent communication with family members and caregivers.

Families may also find it difficult to coordinate care, follow up on daily well-being, and keep track of caregiving activities.

ElderCare Connect is designed to support better communication and organized care coordination through accessible mobile technology.

## Our Mission

To make elderly care more connected, accessible, and coordinated by bringing families and caregivers closer to the people they support.

---

## Application Demo

Watch the ElderCare Connect application demonstration:

[![Watch ElderCare Connect Demo](https://img.youtube.com/vi/YOUTUBE_VIDEO_ID/hqdefault.jpg)](YOUTUBE_DEMO_URL)

**[Watch the full demonstration on YouTube](YOUTUBE_DEMO_URL)**

The demonstration will cover:

1. User registration and authentication.
2. Elder onboarding and profile setup.
3. Role-based dashboards.
4. Daily check-in workflows.
5. Family connections.
6. Caregiver coordination and visit management.
7. Administrator management interfaces.

*Replace `YOUTUBE_VIDEO_ID` and `YOUTUBE_DEMO_URL` with the actual video details after uploading the demonstration.*

---

## Features

ElderCare Connect is organized around four main user roles.

### 1. Elder Experience

Designed with simplicity, accessibility, and ease of navigation in mind.

- Elder dashboard.
- Daily check-in interface.
- Check-in history.
- Check-in schedule setup.
- Emergency contact management.
- Family connection screens.
- Caregiver information.
- Caregiver approval screens.
- Accessibility settings.
- Notifications.
- Profile management.

### 2. Family Experience

Helps family members stay informed and connected with elderly relatives.

- Family dashboard.
- Connected elder details.
- Elder check-in history.
- Family invitations.
- Family notifications.
- Notification preferences.
- Family profile management.

### 3. Caregiver Experience

Provides interfaces for organizing caregiving responsibilities and elderly support.

- Caregiver dashboard.
- Assigned elderly members.
- Elder details.
- Care plans.
- Visit scheduling.
- Visit recording.
- Visit history.
- Caregiver alerts.
- Caregiver profile.
- Caregiver application and approval workflow.

### 4. Administrator Experience

Provides management interfaces for coordinating users and care operations.

- Administrator dashboard.
- User management.
- Elder management.
- Caregiver management.
- Caregiver applications and approvals.
- Caregiver assignments.
- Alert management.
- Activity logs.
- Reports.

### 5. Accessibility and Usability

The application emphasizes an elderly-friendly experience.

- Guided onboarding.
- Dedicated accessibility settings.
- Clear navigation.
- Readable layouts and controls.
- Consistent interface design.
- Simple and recognizable visual identity.

> **Implementation status:** The repository contains the application screens, models, repositories, Firebase configuration, and backend function source code. Not every screen or workflow is fully connected to a production backend. Some features currently use local or sample data. Feature availability must be verified in the running application.

---

## Screenshots

The screenshots below will showcase the main application experiences. Save actual screenshots from the running application in the `screenshots/` directory.

### Authentication and Onboarding

| Login | Registration | Elder Onboarding |
|---|---|---|
| ![Login](screenshots/login.png) | ![Registration](screenshots/register.png) | ![Onboarding](screenshots/elder_onboarding.png) |

### Elder Experience

| Elder Dashboard | Daily Check-in | Elder Profile |
|---|---|---|
| ![Elder Dashboard](screenshots/elder_dashboard.png) | ![Elder Check-in](screenshots/elder_checkin.png) | ![Elder Profile](screenshots/elder_profile.png) |

### Family and Caregiver Experience

| Family Dashboard | Caregiver Dashboard | Caregiver Schedule |
|---|---|---|
| ![Family Dashboard](screenshots/family_dashboard.png) | ![Caregiver Dashboard](screenshots/caregiver_dashboard.png) | ![Caregiver Schedule](screenshots/caregiver_schedule.png) |

### Administrator Experience

| Administrator Dashboard | User Management | Caregiver Assignments |
|---|---|---|
| ![Admin Dashboard](screenshots/admin_dashboard.png) | ![Admin Users](screenshots/admin_users.png) | ![Admin Assignments](screenshots/admin_assignments.png) |

---

## Technology Stack

ElderCare Connect uses Flutter for mobile development and Firebase for backend services.

### Mobile Application

| Technology | Logo | Purpose |
|---|---|---|
| Flutter | ![Flutter](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg) | Cross-platform application development |
| Dart | ![Dart](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg) | Main programming language |
| Material Design 3 | ![Material Design](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/google/google-original.svg) | UI components and application theming |

### Backend and Database

| Technology | Logo | Purpose |
|---|---|---|
| Firebase | ![Firebase](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-original.svg) | Backend platform |
| Firebase Authentication | ![Firebase](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-original.svg) | User authentication |
| Cloud Firestore | ![Firestore](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-original.svg) | NoSQL cloud database |
| Firebase Cloud Functions | ![Firebase](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-original.svg) | Server-side application functions |
| Node.js | ![Node.js](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg) | Cloud Functions runtime |

### Development Tools

| Tool | Logo | Purpose |
|---|---|---|
| Git | ![Git](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/git/git-original.svg) | Version control |
| GitHub | ![GitHub](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/github/github-original.svg) | Source code hosting |
| Android Studio | ![Android Studio](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/androidstudio/androidstudio-original.svg) | Android development and testing |
| Visual Studio Code | ![VS Code](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/vscode/vscode-original.svg) | Code editor |
| npm | ![npm](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/npm/npm-original-wordmark.svg) | Node.js dependency management |

### Design System

The application follows a consistent visual identity.

| Design Element | Value |
|---|---|
| Primary color | `#087F70` |
| Background color | `#F7F9FA` |
| Card surfaces | White |
| UI system | Material Design 3 |
| Design priority | Accessibility and simplicity |

---

## Architecture

ElderCare Connect follows a layered project organization that separates presentation, application logic, data access, and backend functionality.

### Application Layers

| Layer | Responsibility |
|---|---|
| Presentation | Flutter screens and user interfaces |
| Models | Application entities and data structures |
| Repositories | Firestore data access and persistence |
| Services | Authentication and application services |
| Utilities | Shared data conversion and helper functions |
| Backend | Firebase Cloud Functions and security rules |

### Architecture Diagram

```mermaid
flowchart TD
    A[Application Users]
    B[Flutter Application]
    C[Role-Based Screens]
    D[Models]
    E[Repositories]
    F[Services]
    G[Firebase Authentication]
    H[Cloud Firestore]
    I[Cloud Functions]
    J[Firestore Security Rules]

    A --> B
    B --> C
    C --> D
    C --> E
    C --> F
    E --> H
    F --> G
    F --> H
    H --> J
    I --> H
```

### How the Application Works

1. Users interact with the Flutter application.
2. The application presents the appropriate role-based screens.
3. Models represent the data used throughout the application.
4. Repositories manage data access.
5. Services coordinate application operations such as authentication.
6. Firebase provides cloud authentication and database services.
7. Firestore security rules define access permissions.
8. Cloud Functions provide server-side workflows.

---

## Project Structure

```text
ElderCare-Mobile/
│
├── android/                     # Android platform configuration
├── ios/                         # iOS platform configuration
├── linux/                       # Linux platform configuration
├── macos/                       # macOS platform configuration
├── web/                         # Web platform configuration
│
├── assets/                      # Application assets
│
├── functions/                   # Firebase Cloud Functions
│   ├── caregiver_accounts.js
│   ├── index.js
│   ├── package.json
│   └── package-lock.json
│
├── scripts/
│   └── bootstrap_admin.js       # Administrator provisioning
│
├── lib/
│   ├── models/                  # Application data models
│   ├── repositories/            # Firestore repositories
│   ├── screens/
│   │   ├── admin/               # Administrator screens
│   │   ├── auth/                # Authentication screens
│   │   ├── caregiver/           # Caregiver screens
│   │   ├── elder/               # Elder screens
│   │   ├── family/              # Family screens
│   │   ├── onboarding/          # Onboarding screens
│   │   └── shared/              # Shared screens
│   ├── services/                # Application services
│   ├── utils/                   # Shared utilities
│   ├── firebase_options.dart   # FlutterFire configuration
│   └── main.dart               # Application entry point
│
├── screenshots/                 # Application screenshots
│
├── firebase.json                # Firebase configuration
├── firestore.rules              # Firestore security rules
├── pubspec.yaml                 # Flutter dependencies
├── pubspec.lock                 # Locked dependencies
├── analysis_options.yaml        # Dart analysis configuration
├── .gitignore                   # Git exclusions
└── README.md
```

---

## Installation and Setup

Follow these instructions to set up ElderCare Connect on your development machine.

### Prerequisites

Install the following:

- Flutter SDK.
- Dart SDK (included with Flutter).
- Android Studio or Visual Studio Code.
- Android SDK.
- Android emulator or physical Android device.
- Node.js and npm for Cloud Functions.
- Firebase CLI.
- Access to the configured Firebase project.

### 1. Clone the Repository

```bash
git clone https://github.com/NKBelie/ElderCare-Mobile.git
```

Navigate into the project directory:

```bash
cd ElderCare-Mobile
```

### 2. Verify Flutter Installation

```bash
flutter doctor
```

Resolve any required environment issues before continuing.

### 3. Install Flutter Dependencies

```bash
flutter pub get
```

### 4. Configure Firebase

The configured Firebase project ID is:

```text
eldercare-ca0d6
```

The repository includes FlutterFire configuration and Android Firebase configuration.

You must have access to the Firebase project to use its services.

Install Firebase CLI:

```bash
npm install -g firebase-tools
```

Authenticate:

```bash
firebase login
```

If you are configuring a different Firebase project, install FlutterFire CLI:

```bash
dart pub global activate flutterfire_cli
```

Generate configuration for your own Firebase project:

```bash
flutterfire configure --project=YOUR_FIREBASE_PROJECT_ID
```

Do not regenerate the existing configuration unless you intend to use a different Firebase project.

### 5. Install Cloud Functions Dependencies

From the project root:

```bash
cd functions
npm ci
```

Return to the root directory:

```bash
cd ..
```

### 6. Run the Application

Check available devices:

```bash
flutter devices
```

Start ElderCare Connect:

```bash
flutter run
```

### 7. Run Static Analysis

```bash
flutter analyze
```

### 8. Format Dart Source Code

```bash
dart format lib
```

### 9. Run Automated Tests

```bash
flutter test
```

---

## Firebase Configuration

ElderCare Connect uses Firebase as its backend infrastructure.

### Firebase Services

**Firebase Authentication**

Provides the authentication infrastructure for application users.

**Cloud Firestore**

Stores application data using collections and documents.

**Firebase Cloud Functions**

Provides server-side functionality, including caregiver account management and scheduled check-in and alert workflows.

**Firestore Security Rules**

Defines access permissions for Firestore data.

### Deploying Cloud Functions

Before deployment, make sure you have access to the correct Firebase project and have reviewed the function and security configuration.

Select the project:

```bash
firebase use eldercare-ca0d6
```

Install backend dependencies:

```bash
cd functions
npm ci
cd ..
```

Deploy Cloud Functions:

```bash
firebase deploy --only functions
```

Deploy Firestore rules:

```bash
firebase deploy --only firestore:rules
```

> **Important:** The current Firestore rules are a baseline and require further review and completion before production deployment. Do not deploy them to production without verifying authorization for every application workflow.

---

## Download

### Android Application

[![Download Android APK](https://img.shields.io/badge/Download-Android_APK-087F70?style=for-the-badge&logo=android&logoColor=white)](https://github.com/NKBelie/ElderCare-Mobile/releases/latest)

Download the latest Android package from:

**[ElderCare Connect — GitHub Releases](https://github.com/NKBelie/ElderCare-Mobile/releases)**

### Build the APK Locally

Generate a release APK:

```bash
flutter build apk --release
```

The generated file will be available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Install it on a connected Android device:

```bash
flutter install
```

The downloadable APK will become available after the tested `v1.0.0` release has been published.

---

## Testing and Quality Assurance

The following commands help validate the Flutter project during development.

| Check | Command |
|---|---|
| Install dependencies | `flutter pub get` |
| Format Dart code | `dart format lib` |
| Static analysis | `flutter analyze` |
| Automated tests | `flutter test` |
| Connected devices | `flutter devices` |
| Build Android APK | `flutter build apk --release` |

Testing should include:

- Authentication and onboarding.
- Role-based navigation.
- Elder check-in workflows.
- Family and caregiver screens.
- Firestore permissions.
- Cloud Functions behavior.
- Android installation and device compatibility.

Only verified test results should be reported as completed.

---

## Security and Privacy

ElderCare Connect is intended to handle information related to elderly users and their care. Protecting user information is therefore an important part of the project.

The repository includes:

- Firebase Authentication configuration.
- Firestore security rules.
- Environment-based administrator provisioning.
- Git ignore rules for sensitive local files.
- Role-oriented application screens.

### Security Practices

- Never commit passwords or private credentials.
- Never publish Firebase service-account private keys.
- Protect administrator provisioning credentials.
- Review Firestore rules before production deployment.
- Validate authorization on the backend, not only in the user interface.
- Ensure users cannot access records belonging to unauthorized users.

---

## Future Improvements

Planned areas for continued development include:

- Complete integration of all role-based screens with Firestore.
- End-to-end daily check-in persistence.
- Full family invitation and connection workflows.
- Complete caregiver assignment and approval workflows.
- Reliable notification delivery and escalation.
- More comprehensive accessibility options.
- Automated unit, widget, and integration tests.
- Production security review and deployment.
- Improved reporting and care coordination.

---

## Author

**Belie NDAYISABA KAMARIZA**

| Information | Details |
|---|---|
| University | Adventist University of Central Africa (AUCA) |
| Programme | Bachelor of Science in Information Technology |
| Specialization | Software Engineering |
| Student ID | `27174` |
| GitHub | [@NKBelie](https://github.com/NKBelie) |
| Repository | [ElderCare-Mobile](https://github.com/NKBelie/ElderCare-Mobile) |

---

## Acknowledgements

ElderCare Connect is developed as part of a mobile application capstone project, applying mobile software engineering, Firebase backend services, user-centered design, and accessibility principles to an important community need.

---

**ElderCare Connect — Connecting generations through better care.**

Made with Flutter and Firebase.
