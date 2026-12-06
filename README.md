![ElderCare Connect Poster]()

# 💚 ElderCare Connect

**ElderCare Connect is a Flutter mobile application that connects elderly people, their families, and caregivers to support wellbeing, communication, and coordinated elderly care.**

[Features](#-features) · [Screenshots](#-screenshots) · [Demo](#-demo) · [Download](#-download) · [Architecture](#-how-it-is-built) · [Installation](#-run-it-yourself)

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)
![Cloud Firestore](https://img.shields.io/badge/Cloud%20Firestore-FFCA28?logo=firebase&logoColor=black)
![Node.js](https://img.shields.io/badge/Node.js-339933?logo=nodedotjs&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?logo=android&logoColor=white)

---

## 🎬 Demo

### Experience ElderCare Connect

A complete application walkthrough will demonstrate registration, the main user journeys, and the key features for elderly people, family members, caregivers, and administrators.

**Demo video:** To be added.

Replace the placeholder below when the YouTube video is published:

```markdown
[![Watch ElderCare Connect Demo](https://img.youtube.com/vi/VIDEO_ID/maxresdefault.jpg)](https://www.youtube.com/watch?v=VIDEO_ID)
```

The demonstration should be approximately 2–4 minutes, as required by the capstone submission guide.

---

## 📲 Download

### ElderCare Connect – Android Application

The Android APK will be available through the GitHub Releases section.

**[Download ElderCare Connect APK](https://github.com/NKBelie/ElderCare-Mobile/releases/latest)**

<text>Release target: **v1.0.0**</text>

The download link will provide the APK once the release has been published and the APK attached.

**QR code:** Add a QR code pointing to the same GitHub Release download page after publishing the release.

---

## 🚀 Features

ElderCare Connect provides dedicated experiences for four types of users.

### 👵 Elder Features

- Personal dashboard.
- Wellbeing check-in interface.
- Check-in history and schedule.
- Emergency contact information.
- Family information.
- Caregiver information and approval workflow.
- Accessibility settings.
- Notifications and profile management.

### 👨‍👩‍👧 Family Features

- Family dashboard.
- Connected elderly person information.
- Check-in history.
- Family invitations.
- Notification preferences.
- Profile management.

### 🧑‍⚕️ Caregiver Features

- Caregiver dashboard.
- Assigned elderly people.
- Elder details.
- Care plan information.
- Visit scheduling and history.
- Visit recording interface.
- Caregiver application and approval workflow.
- Alerts and profile management.

### 🛡️ Administrator Features

- Administrative dashboard.
- Elder and user management.
- Caregiver management and approvals.
- Caregiver assignments.
- Alert management.
- Activity logs.
- Reports.

### ♿ Accessibility and Usability

- Role-based user interfaces.
- Accessibility preferences.
- Guided and adaptive interface concepts.
- Clear navigation and readable layouts.
- Consistent mobile-first design.

> Some screens and workflows are still being integrated with live Firebase data. The feature list describes the application's implemented interfaces and intended functionality, not a claim that every workflow is production-ready.

---

## 📸 Screenshots

Screenshots are organized by user role and feature.

Add the actual application screenshots to the repository's `screenshots/` directory.

### 👵 Elder Experience

| Elder Dashboard | Wellbeing Check-in |
|---|---|
| ![Elder Dashboard](screenshots/elder_dashboard.png) | ![Elder Check-in](screenshots/elder_checkin.png) |

| Elder Profile | Accessibility Settings |
|---|---|
| ![Elder Profile](screenshots/elder_profile.png) | ![Accessibility Settings](screenshots/accessibility_settings.png) |

### 👨‍👩‍👧 Family Experience

| Family Dashboard | Check-in History |
|---|---|
| ![Family Dashboard](screenshots/family_dashboard.png) | ![Family Check-in History](screenshots/family_checkin_history.png) |

### 🧑‍⚕️ Caregiver Experience

| Caregiver Dashboard | Visit Schedule |
|---|---|
| ![Caregiver Dashboard](screenshots/caregiver_dashboard.png) | ![Caregiver Schedule](screenshots/caregiver_schedule.png) |

### 🛡️ Administrator Experience

| Admin Dashboard | User Management |
|---|---|
| ![Admin Dashboard](screenshots/admin_dashboard.png) | ![Admin Users](screenshots/admin_users.png) |

---

## 🏗️ How It Is Built

ElderCare Connect is developed using Flutter and Dart, with Firebase services supporting authentication, cloud data storage, and backend functionality.

### 🛠️ Technology Stack

| Category | Technology | Purpose |
|---|---|---|
| Mobile Framework | Flutter | Cross-platform application development |
| Programming Language | Dart | Application development |
| Authentication | Firebase Authentication | User authentication |
| Database | Cloud Firestore | Cloud data storage |
| Backend | Firebase Cloud Functions | Server-side operations |
| Runtime | Node.js | Cloud Functions runtime |
| UI | Material Design | User interface components |
| Version Control | Git | Source code management |
| Repository Hosting | GitHub | Project hosting and collaboration |

### Technology Logos

| Flutter | Dart | Firebase | Node.js |
|---|---|---|---|
| ![Flutter](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg) | ![Dart](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg) | ![Firebase](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-plain.svg) | ![Node.js](https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg) |

### 🎨 Design System

The application uses a teal-based design system intended to communicate trust, care, safety, and calmness.

| Design Element | Color |
|---|---|
| Primary | `#087F70` |
| Background | `#F7F9FA` |
| Surface | `#FFFFFF` |
| Accent | Soft mint |
| Text | Dark neutral |

### 📂 Project Folder Structure

```text
elder_care/
│
├── android/
├── ios/
├── web/
├── linux/
├── macos/
├── windows/
│
├── assets/
│   └── images/
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │
│   ├── repositories/
│   │
│   ├── services/
│   │
│   ├── utils/
│   │
│   └── screens/
│       ├── admin/
│       ├── auth/
│       ├── caregiver/
│       ├── elder/
│       ├── family/
│       ├── onboarding/
│       └── shared/
│
├── functions/
│   ├── index.js
│   ├── caregiver_accounts.js
│   ├── package.json
│   └── package-lock.json
│
├── firestore.rules
├── firebase.json
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

### 🧩 Architecture Layers

| Layer | Responsibility |
|---|---|
| Screens | User interfaces and navigation |
| Models | Application data structures |
| Repositories | Data access and organization |
| Services | Application operations and Firebase integration |
| Firebase | Authentication and cloud database |
| Cloud Functions | Server-side functionality |

### 🔄 Application Architecture

```mermaid
flowchart TD
    A[Application Users] --> B[Flutter Application]

    B --> C[Authentication]
    B --> D[Role-Based Screens]

    D --> E[Elder]
    D --> F[Family]
    D --> G[Caregiver]
    D --> H[Administrator]

    B --> I[Models]
    I --> J[Repositories]
    J --> K[Services]

    C --> L[Firebase Authentication]
    K --> M[Cloud Firestore]
    K --> N[Cloud Functions]

    O[Firestore Security Rules] --> M
```

---

## 💻 Run It Yourself

### Prerequisites

Before running the application, install:

- Flutter SDK.
- Dart SDK.
- Android Studio or Visual Studio Code.
- Android emulator or physical Android device.
- Node.js and npm for Cloud Functions.
- Firebase account.
- Git.

Check your Flutter installation:

```bash
flutter doctor
```

### 1. Clone the Repository

```bash
git clone https://github.com/NKBelie/ElderCare-Mobile.git
```

Navigate into the project:

```bash
cd ElderCare-Mobile
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

ElderCare Connect uses the Firebase project:

```text
eldercare-ca0d6
```

For Android, ensure the Firebase configuration file is available at:

```text
android/app/google-services.json
```

If Firebase needs to be configured again, install FlutterFire CLI:

```bash
dart pub global activate flutterfire_cli
```

Run:

```bash
flutterfire configure
```

Select the appropriate Firebase project and platforms.

### 4. Run the Application

Check connected devices:

```bash
flutter devices
```

Start the application:

```bash
flutter run
```

### 5. Run on Chrome

```bash
flutter run -d chrome
```

### 6. Build Android APK

```bash
flutter build apk --release
```

The generated APK is normally located at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### 7. Build Android App Bundle

```bash
flutter build appbundle --release
```

---

## ☁️ Backend Setup

The application uses Firebase Authentication, Cloud Firestore, and Firebase Cloud Functions.

### Firebase Services

| Service | Purpose |
|---|---|
| Firebase Authentication | Authentication |
| Cloud Firestore | Cloud database |
| Cloud Functions | Backend operations |
| Firestore Security Rules | Database access control |

### Install Cloud Functions Dependencies

```bash
cd functions
npm install
```

Return to the project root:

```bash
cd ..
```

Deploy Cloud Functions when ready:

```bash
firebase deploy --only functions
```

Deploy Firestore rules after reviewing them:

```bash
firebase deploy --only firestore:rules
```

**Security note:** The current Firestore rules are a baseline and require further review and testing before production deployment.

---

## 🧪 Testing

Check Dart code:

```bash
flutter analyze
```

Run automated tests:

```bash
flutter test
```

Generate coverage information:

```bash
flutter test --coverage
```

Important areas for testing include:

- Authentication.
- Role-based navigation.
- Elder check-in workflows.
- Family connections.
- Caregiver assignments.
- Care visit operations.
- Administrator permissions.
- Firebase integration.
- Database access rules.
- Accessibility behavior.

---

## 🔐 Security and Privacy

ElderCare Connect prioritizes protecting user information and supporting secure access.

Security considerations include:

- Firebase Authentication.
- Firestore security rules.
- Role-based access control.
- User data ownership validation.
- Secure backend configuration.
- Protection of credentials and private keys.
- Validation of user-submitted information.

Production use requires additional security review and testing.

---

## 📊 Development Status

| Component | Status |
|---|---|
| Flutter project structure | Established |
| Firebase configuration | Established |
| Authentication interfaces | Developed |
| Elder screens | Developed |
| Family screens | Developed |
| Caregiver screens | Developed |
| Administrator screens | Developed |
| Models and repositories | Established |
| Firebase integration | Partial |
| Cloud Functions | Structure established |
| Firestore security rules | Baseline available |
| Automated testing | Requires expansion |
| Production deployment | Not confirmed |

The application is under active development. A developed interface does not necessarily mean that its complete backend workflow is operational.

---

## 👩‍💻 Author

**Belie NDAYISABA KAMARIZA**

Student ID: **[27174]**

- GitHub: [@NKBelie](https://github.com/NKBelie)
- Repository: [ElderCare-Mobile](https://github.com/NKBelie/ElderCare-Mobile)

---

## 🙏 Acknowledgements

- Adventist University of Central Africa (AUCA).
- AUCA Innovation Center.
- Flutter and Dart communities.
- Firebase developer community.
- Everyone contributing to technology-driven elderly care solutions.

---

# 💚 ElderCare Connect

### Care Today. Peace Tomorrow.

**Supporting independence. Strengthening families. Improving care.**
