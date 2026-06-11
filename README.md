<p align="center">
  <img src="https://img.icons8.com/3d-fluency/94/delivery-truck.png" width="80" alt="Zipkar Logo"/>
</p>

<h1 align="center">📦 Zipkar Parcel — Hyperlocal Delivery Platform</h1>

<p align="center">
  <em>A modern, full-featured parcel delivery ecosystem built with Flutter — designed for speed, reliability, and a delightful user experience.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white" alt="Dart"/>
  <img src="https://img.shields.io/badge/Google_Maps-Integrated-4285F4?logo=googlemaps&logoColor=white" alt="Google Maps"/>
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-green" alt="Platforms"/>
  <img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="License"/>
</p>

---

## 🚀 About the Project

**Zipkar Parcel** is a hyperlocal parcel delivery platform consisting of **two Flutter applications** that work in tandem:

1. **User App** — For customers who want to send parcels, track deliveries in real-time, and manage their delivery preferences.
2. **Delivery Agent App** — For delivery partners to manage orders, view earnings, toggle availability, and handle pickups and drop-offs.

The platform aims to provide an **Uber-for-parcels** experience with Google Maps integration, OTP-based authentication, real-time order tracking, and a polished Material Design interface.

---

## ✨ Key Features

### 📱 User App (`User_Side/`)

| Feature | Description |
|---------|-------------|
| **Welcome & Onboarding** | Engaging welcome screen with branded UI and smooth navigation |
| **Phone Auth + OTP** | Phone number-based signup/login with OTP verification flow |
| **Send Parcel** | Form-driven parcel booking with sender/recipient locations, parcel type, weight, and scheduled pickup |
| **Google Maps Integration** | Interactive maps for selecting pickup/drop locations with real-time camera positioning |
| **Track Order** | Real-time order tracking with progress stepper (Confirmed → Picked Up → In Transit → Delivered) |
| **Live Location Map** | Embedded Google Map showing delivery agent's live position |
| **Profile Management** | Edit profile, view order history, manage payment methods, and address book |
| **Notifications & FAQs** | In-app notification center and searchable FAQ section |
| **Custom Theming** | Green accent (#00B14F) design system with Poppins font family |

### 🛵 Delivery Agent App (`Delivery_Agent/`)

| Feature | Description |
|---------|-------------|
| **Agent Login & Signup** | Dedicated auth with vehicle details and driver's license fields |
| **Dashboard** | At-a-glance view of today's earnings, active orders, and assigned orders |
| **Online/Offline Toggle** | Real-time availability switch to go on/off duty |
| **Earnings Chart** | Custom-built bar chart widget visualizing daily earnings (Mon–Sun) |
| **Earnings History** | Tabbed view with Daily, Weekly, and Monthly earnings breakdown |
| **Delivery History** | Scrollable list of completed deliveries with route info and payment amounts |
| **Agent Profile** | Profile management, bank details, performance ratings, and support center |
| **Bottom Navigation** | Three-tab layout: Dashboard, Earnings, Profile |

---

## 🏗️ Tech Stack

| Technology | Purpose |
|-----------|---------|
| **Flutter 3.x** | Cross-platform UI framework |
| **Dart 3.x** | Programming language |
| **Google Maps Flutter** | Interactive maps for location picking and live tracking |
| **HTTP Package** | REST API integration for backend communication |
| **intl** | Date and time formatting |
| **Fluttertoast** | Toast notifications |
| **Material Design 3** | UI component library |
| **Custom Fonts (Poppins)** | Typography system |

---

## 📁 Project Structure

```
Zipkar/
├── README.md
├── .gitignore
│
├── User_Side/
│   └── user_side/                    # Flutter project
│       ├── lib/
│       │   ├── main.dart             # App entry point
│       │   ├── core/
│       │   │   ├── theme/
│       │   │   │   └── app_theme.dart        # Design system & colors
│       │   │   └── widgets/
│       │   │       └── section_card.dart      # Reusable card component
│       │   └── features/
│       │       ├── authentication/
│       │       │   └── screens/
│       │       │       ├── welcome_screen.dart
│       │       │       ├── signup_screen.dart
│       │       │       ├── login_screen.dart
│       │       │       ├── forgot_password_screen.dart
│       │       │       └── otp_verification_screen.dart
│       │       ├── delivery/
│       │       │   ├── screens/
│       │       │   │   ├── send_parcel_screen.dart
│       │       │   │   └── track_order_screen.dart
│       │       │   └── widgets/
│       │       │       └── progress_step.dart
│       │       ├── profile/
│       │       │   ├── screens/
│       │       │   │   ├── profile_screen.dart
│       │       │   │   ├── edit_profile_screen.dart
│       │       │   │   ├── order_history_screen.dart
│       │       │   │   ├── payment_method_screen.dart
│       │       │   │   ├── address_book_screen.dart
│       │       │   │   ├── notification_screen.dart
│       │       │   │   └── faq_screen.dart
│       │       │   └── widgets/
│       │       │       └── profile_menu_item.dart
│       │       └── shell/
│       │           └── app_shell.dart        # Bottom nav container
│       ├── assets/
│       │   └── fonts/                        # Poppins font files
│       ├── pubspec.yaml
│       └── android/ ios/ web/ ...            # Platform configs
│
└── Delivery_Agent/
    └── delivery_agent_app/           # Flutter project
        ├── lib/
        │   └── main.dart             # Complete agent app (single-file)
        ├── pubspec.yaml
        └── android/ ios/ web/ ...    # Platform configs
```

---

## 🎨 Architecture

The project follows a **feature-first architecture** for the User App:

```
lib/
├── core/           → Shared theme, widgets, and utilities
└── features/       → Feature modules
    ├── authentication/  → Login, Signup, OTP flows
    ├── delivery/        → Send parcel, Track order
    ├── profile/         → User profile & settings
    └── shell/           → App scaffold with bottom navigation
```

Each feature module contains:
- `screens/` — Full-page UI widgets
- `widgets/` — Feature-specific reusable components

The Delivery Agent App uses a **single-file architecture** (`main.dart`) with all screens, widgets, and theme definitions co-located for simplicity.

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or later)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/) with Flutter extension
- A Google Maps API key (for map features)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Krish6115/zipkarparcelfrontend.git
   cd zipkarparcelfrontend
   ```

2. **Run the User App**
   ```bash
   cd User_Side/user_side
   flutter pub get
   flutter run
   ```

3. **Run the Delivery Agent App**
   ```bash
   cd Delivery_Agent/delivery_agent_app
   flutter pub get
   flutter run
   ```

### Google Maps Setup

Add your API key to the respective platform files:

- **Android**: `android/app/src/main/AndroidManifest.xml`
  ```xml
  <meta-data android:name="com.google.android.geo.API_KEY"
             android:value="YOUR_API_KEY"/>
  ```

- **iOS**: `ios/Runner/AppDelegate.swift`
  ```swift
  GMSServices.provideAPIKey("YOUR_API_KEY")
  ```

---

## 📸 Screenshots

> Screenshots coming soon! The app features a clean green-themed UI with Material Design components, Google Maps integration, and smooth navigation transitions.

---

## 🛤️ Roadmap

- [x] User authentication (Phone + OTP)
- [x] Send parcel with location picker
- [x] Real-time order tracking with progress stepper
- [x] Delivery agent dashboard with earnings
- [x] Profile management system
- [ ] Push notifications
- [ ] Payment gateway integration (Razorpay/Stripe)
- [ ] Real-time location streaming via WebSocket
- [ ] Backend API integration (FastAPI)
- [ ] Rating & review system

---

## 🤝 Contributing

Contributions are welcome! Feel free to:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'feat: add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

## 👥 Authors

- **Krish** — [GitHub](https://github.com/Krish6115)

---

<p align="center">
  Made with ❤️ and Flutter
</p>