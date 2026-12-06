# ElderCare Connect

\<p align="center">   \<img src="assets/images/eldercare_poster.png" alt="ElderCare Connect - Connecting generations through better care" width="900"/> \</p>

\<h1 align="center">ElderCare Connect\</h1>

\<p align="center">   \<strong>Connecting generations through better care.\</strong>   \<br/>   A mobile application designed to help elderly people in Rwanda stay connected with their families and caregivers through daily check-ins, care coordination, and support. \</p>

\<p align="center">   \<a href="[https://flutter.dev/](https://flutter.dev/)">\<img src="[https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter\&logoColor=white)" alt="Flutter"/>\</a>   \<a href="[https://dart.dev/](https://dart.dev/)">\<img src="[https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart\&logoColor=white)" alt="Dart"/>\</a>   \<a href="[https://firebase.google.com/](https://firebase.google.com/)">\<img src="[https://img.shields.io/badge/Firebase-Backend-FFCA28?logo=firebase&logoColor=black](https://img.shields.io/badge/Firebase-Backend-FFCA28?logo=firebase\&logoColor=black)" alt="Firebase"/>\</a>   \<a href="[https://firebase.google.com/products/firestore](https://firebase.google.com/products/firestore)">\<img src="[https://img.shields.io/badge/Cloud-Firestore-FFCA28?logo=firebase&logoColor=black](https://img.shields.io/badge/Cloud-Firestore-FFCA28?logo=firebase\&logoColor=black)" alt="Cloud Firestore"/>\</a>   \<a href="[https://github.com/NKBelie/ElderCare-Mobile](https://github.com/NKBelie/ElderCare-Mobile)">\<img src="[https://img.shields.io/badge/Platform-Android%20%7C%20iOS-34A853](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-34A853)" alt="Platforms"/>\</a> \</p>

\<p align="center">   \<a href="#features">Features\</a> •   \<a href="#screenshots">Screenshots\</a> •   \<a href="#technology-stack">Technology\</a> •   \<a href="#architecture">Architecture\</a> •   \<a href="#installation-and-setup">Installation\</a> •   \<a href="#download">Download\</a> \</p>

---

## Overview

ElderCare Connect is a Flutter-based mobile application developed to improve how elderly people receive support and stay connected with the people who care about them.

As families become increasingly busy and elderly people may need assistance with everyday activities, maintaining communication and coordinating care can become challenging.

ElderCare Connect aims to address this challenge by bringing elderly users, family members, caregivers, and administrators into one coordinated platform.

The application provides role-based experiences, daily check-in interfaces, caregiver coordination screens, family connections, care schedules, and support workflows.

### Our mission

To make elderly care more connected, accessible, and coordinated by using mobile technology to bring families and caregivers closer to the people they support.

## Demo Video

\<p align="center">   \<a href="YOUTUBE_DEMO_URL">     \<img src="[https://img.youtube.com/vi/YOUTUBE_VIDEO_ID/hqdefault.jpg](https://img.youtube.com/vi/YOUTUBE_VIDEO_ID/hqdefault.jpg)" alt="Watch the ElderCare Connect application demonstration" width="720"/>   \</a> \</p>

\<p align="center">   \<strong>\<a href="YOUTUBE_DEMO_URL">Watch the full ElderCare Connect demonstration on YouTube\</a>\</strong> \</p>

The demonstration will showcase:

- Account registration and authentication.
- Elder onboarding and profile setup.
- Role-based dashboards.
- Daily check-in workflows.
- Family connections and caregiver coordination.
- Caregiver visits and schedules.
- Administrator management screens.

*Replace the YouTube placeholders with the actual video URL and video ID after publishing the demonstration.*

## Features

ElderCare Connect is organized around four main user roles.

### 1. Elder experience

Designed with simplicity, accessibility, and ease of navigation in mind.

- Elder dashboard.
- Daily check-in interface.
- Check-in history.
- Check-in schedule setup.
- Emergency contact management.
- Family connection screens.
- Caregiver information.
- Caregiver approval screens.
- Accessibility preferences.
- Notifications and profile management.

### 2. Family experience

Helps family members stay informed and connected with elderly relatives.

- Family dashboard.
- Connected elder details.
- Elder check-in history.
- Family invitations.
- Family notifications.
- Notification preferences.
- Family profile management.

### 3. Caregiver experience

Provides screens for organizing caregiver responsibilities and elderly support.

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

### 4. Administrator experience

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

### 5. Accessibility and usability

The application emphasizes an elderly-friendly experience.

- Guided onboarding.
- Dedicated accessibility settings.
- Clear navigation.
- Readable layouts and controls.
- Consistent interface design.
- A simple and recognizable visual identity.

> **Implementation note:** The repository contains the screens, models, repositories, Firebase configuration, and backend function source code. Not every screen or workflow is fully connected to a production backend. Some currently use local or sample data. The availability of individual features must be verified in the running application.

---

## Screenshots

The following screenshots will showcase the main application experiences.

\<p align="center">
&#x20; \<strong>Authentication and onboarding\</strong>
\</p>

\<p align="center">
&#x20; \<img src="screenshots/login.png" width="30%" alt="Login screen"/>
&#x20; \<img src="screenshots/register.png" width="30%" alt="Registration screen"/>
&#x20; \<img src="screenshots/elder_onboarding.png" width="30%" alt="Elder onboarding"/>
\</p>

\<p align="center">
&#x20; \<strong>Elder experience\</strong>
\</p>

\<p align="center">   \<img src="screenshots/elder_dashboard.png" width="30%" alt="Elder dashboard"/>   \<img src="screenshots/elder_checkin.png" width="30%" alt="Elder check-in"/>   \<img src="screenshots/elder_profile.png" width="30%" alt="Elder profile"/> \</p>

\<p align="center">   \<strong>Family and caregiver experience\</strong> \</p>

\<p align="center">   \<img src="screenshots/family_dashboard.png" width="30%" alt="Family dashboard"/>   \<img src="screenshots/caregiver_dashboard.png" width="30%" alt="Caregiver dashboard"/>   \<img src="screenshots/caregiver_schedule.png" width="30%" alt="Caregiver schedule"/> \</p>

\<p align="center">
&#x20; \<strong>Administrator experience\</strong>
\</p>

\<p align="center">
&#x20; \<img src="screenshots/admin_dashboard.png" width="30%" alt="Administrator dashboard"/>
&#x20; \<img src="screenshots/admin_users.png" width="30%" alt="Administrator user management"/>
&#x20; \<img src="screenshots/admin_assignments.png" width="30%" alt="Caregiver assignment management"/>
\</p>

*Screenshots should be captured from the actual running application and saved in the `screenshots/` directory using the filenames shown above. Remove any entries for screens not yet captured.*

---

## Technology Stack

ElderCare Connect uses Flutter for the mobile application and Firebase for authentication, cloud data, and backend functionality.

| Technology               | Purpose                               |
| ------------------------ | ------------------------------------- |
| Flutter                  | Cross-platform application framework  |
| Dart                     | Main programming language             |
| Material 3               | Application UI components and theming |
| Firebase Authentication  | User authentication                   |
| Cloud Firestore          | NoSQL cloud database                  |
| Firebase Cloud Functions | Backend application functions         |
| Firestore Security Rules | Database access control               |
| Node.js                  | Cloud Functions runtime               |
| npm                      | Backend dependency management         |
| Git                      | Version control                       |
| GitHub                   | Source code hosting and collaboration |

### Design system

The application uses a consistent visual identity:

| Design element   | Value                        |
| ---------------- | ---------------------------- |
| Primary color    | `#087F70`                    |
| Background color | `#F7F9FA`                    |
| Card surfaces    | White                        |
| UI style         | Material Design 3            |
| Design priority  | Accessibility and simplicity |

---

## Architecture

ElderCare Connect uses a layered project organization to separate presentation, application logic, data access, and backend functionality.

### Application layers

| Layer        | Responsibility                              |
| ------------ | ------------------------------------------- |
| Presentation | Flutter screens and user interfaces         |
| Models       | Application entities and data structures    |
| Repositories | Firestore data access and persistence       |
| Services     | Authentication and application services     |
| Utilities    | Shared data conversion and helper functions |
| Backend      | Firebase Cloud Functions and security rules |

### Architecture diagram

```mermaid
flowchart TD
    A[User]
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

### Data flow

1. A user interacts with the Flutter application.
2. The application presents the appropriate role-based screens.
3. Models represent the data used by the application.
4. Repositories handle data access.
5. Services coordinate application operations such as authentication.
6. Firebase provides cloud authentication and database services.
7. Security rules control access to Firestore documents.
8. Cloud Functions provide server-side workflows.

### Project organization

The application source code is organized into feature-specific screens and reusable data layers.

---

## Project Structure

```text
ElderCare-Mobile/
│
├── android/                     # Android application configuration
├── ios/                         # iOS application configuration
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
│   └── bootstrap_admin.js       # Administrator provisioning script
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
│   │   └── shared/              # Shared application screens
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
├── pubspec.lock                 # Locked Flutter dependencies
├── analysis_options.yaml        # Dart analysis configuration
├── .gitignore                   # Git exclusions
└── README.md
```

---

## Installation and Setup

Follow these steps to set up ElderCare Connect on your development machine.

### Prerequisites

Install the following tools:

- Flutter SDK.
- Dart SDK (included with Flutter).
- Android Studio or Visual Studio Code.
- Android SDK.
- Android emulator or physical Android device.
- Node.js and npm for Firebase Cloud Functions.
- Firebase CLI.
- Access to the configured Firebase project.

### 1. Clone the repository

```bash
git clone https://github.com/NKBelie/ElderCare-Mobile.git
```

Navigate into the project:

```bash
cd ElderCare-Mobile
```

### 2. Check your Flutter installation

```bash
flutter doctor
```

Resolve any required environment issues before continuing.

### 3. Install Flutter dependencies

```bash
flutter pub get
```

### 4. Configure Firebase

ElderCare Connect uses Firebase services.

The repository contains FlutterFire configuration and Android Firebase configuration files.

The configured Firebase project ID is:

```text
eldercare-ca0d6
```

You must have access to the Firebase project to use its services.

Install the Firebase CLI:

```bash
npm install -g firebase-tools
```

Authenticate:

```bash
firebase login
```

If you are configuring a different Firebase project, install FlutterFire CLI and regenerate the platform configuration:

```bash
dart pub global activate flutterfire_cli
```

```bash
flutterfire configure --project=YOUR_FIREBASE_PROJECT_ID
```

Do not replace the existing configuration unless you intend to use a different Firebase project.

### 5. Install Cloud Functions dependencies

From the project root:

```bash
cd functions
npm ci
```

Return to the root directory:

```bash
cd ..
```

### 6. Run the application

Check connected devices:

```bash
flutter devices
```

Start ElderCare Connect:

```bash
flutter run
```

### 7. Run static analysis

```bash
flutter analyze
```

### 8. Format the source code

```bash
dart format lib
```

### 9. Run automated tests

```bash
flutter test
```

---

## Firebase Backend

ElderCare Connect uses Firebase as its backend infrastructure.

### Firebase services

**Firebase Authentication**

Provides the authentication infrastructure for application users.

**Cloud Firestore**

Stores application data using structured collections and documents.

**Firebase Cloud Functions**

Provides server-side functionality, including caregiver account management and scheduled check-in and alert workflows.

**Firestore Security Rules**

Defines access permissions for Firestore data.

### Cloud Functions deployment

Before deploying, ensure that you have access to the correct Firebase project and have reviewed the functions and security configuration.

From the project root:

```bash
firebase use eldercare-ca0d6
```

To deploy Cloud Functions:

```bash
firebase deploy --only functions
```

To deploy Firestore rules:

```bash
firebase deploy --only firestore:rules
```

> Do not deploy the current rules to a production environment without first reviewing and completing the required authorization rules for all application workflows. Deployment requires appropriate Firebase permissions.

---

## Download

\<p align="center">   \<a href="[https://github.com/NKBelie/ElderCare-Mobile/releases/latest](https://github.com/NKBelie/ElderCare-Mobile/releases/latest)">     \<img src="[https://img.shields.io/badge/Download-Android%20APK-087F70?style=for-the-badge&logo=android&logoColor=white](https://img.shields.io/badge/Download-Android%20APK-087F70?style=for-the-badge\&logo=android\&logoColor=white)" alt="Download Android APK"/>   \</a> \</p>

The Android installation package will be published under GitHub Releases.

**Latest release:** [ElderCare Connect Releases](https://github.com/NKBelie/ElderCare-Mobile/releases)

### Build an APK yourself

To generate a release APK:

```bash
flutter build apk --release
```

The generated APK will be located at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

For installation on a connected Android device:

```bash
flutter install
```

*The release download will become available after the application has been tested and a versioned APK has been published.*

---

## Testing and Quality Assurance

The following commands are used to validate the Flutter project during development.

| Check                   | Command                       |
| ----------------------- | ----------------------------- |
| Dependency installation | `flutter pub get`             |
| Dart formatting         | `dart format lib`             |
| Static analysis         | `flutter analyze`             |
| Automated tests         | `flutter test`                |
| Connected devices       | `flutter devices`             |
| Android release build   | `flutter build apk --release` |

Testing should include:

- Authentication and onboarding.
- Role-based navigation.
- Elder check-in workflows.
- Family and caregiver screens.
- Firestore permissions.
- Backend function behavior.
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

### Security recommendations

- Never commit passwords or private credentials.
- Never publish Firebase service-account private keys.
- Protect administrator provisioning credentials.
- Review Firestore rules before production deployment.
- Validate authorization on the backend, not only in the user interface.
- Test that users cannot access records belonging to unauthorized users.

The current Firestore rules are a baseline and require further review and completion before production use.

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

| Information    | Details                                                          |
| -------------- | ---------------------------------------------------------------- |
| University     | Adventist University of Central Africa (AUCA)                    |
| Programme      | Bachelor of Science in Information Technology                    |
| Specialization | Software Engineering                                             |
| Student ID     | `27174`                                                          |
| GitHub         | [@NKBelie](https://github.com/NKBelie)                           |
| Project        | [ElderCare Connect](https://github.com/NKBelie/ElderCare-Mobile) |

---

## Acknowledgements

This project is developed as part of a mobile application capstone project, applying mobile software engineering, Firebase backend services, user-centered design, and accessibility principles to an important community need.

\<p align="center">   \<strong>ElderCare Connect\</strong>   \<br/>   Connecting generations through better care.   \<br/>\<br/>   Made with Flutter and Firebase. \</p>
