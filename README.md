# SpaceNews Core - Advanced International News Portal

## Setup Firebase (WAJIB sebelum menjalankan aplikasi)

### 1. Buat Project Firebase
1. Buka https://console.firebase.google.com
2. Klik "Add project" → beri nama (misal: spacenews-core)
3. Aktifkan **Authentication** → Email/Password
4. Aktifkan **Cloud Firestore** → Start in test mode

### 2. Install FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
```

### 3. Konfigurasi Firebase ke Project
```bash
cd spacenews_core
flutterfire configure
```
Pilih project Firebase yang sudah dibuat. Ini akan **otomatis mengganti** `lib/firebase_options.dart` dan menambahkan `google-services.json`.

### 4. Jalankan Aplikasi
```bash
flutter run
```

---

## Struktur Project
```
lib/
├── main.dart
├── firebase_options.dart    ← auto-generated oleh FlutterFire CLI
├── models/
│   └── article.dart
├── services/
│   ├── api_service.dart
│   ├── auth_service.dart
│   └── firestore_service.dart
└── screens/
    ├── splash_screen.dart
    ├── register_screen.dart
    ├── login_screen.dart
    ├── forgot_password_screen.dart
    ├── welcome_screen.dart
    ├── home_screen.dart
    ├── detail_screen.dart
    ├── favorite_screen.dart
    ├── notification_screen.dart
    └── profile_screen.dart
```

## Firestore Structure
```
users/{uid}
  ├── name: string
  ├── email: string
  ├── instagram: string
  └── photoUrl: string
  
users/{uid}/favorites/{articleId}
  ├── id: number
  ├── title: string
  ├── imageUrl: string
  ├── newsSite: string
  ├── summary: string
  └── savedAt: timestamp
```

## API
- Spaceflight News API: https://api.spaceflightnewsapi.net/v4/articles/?limit=20
