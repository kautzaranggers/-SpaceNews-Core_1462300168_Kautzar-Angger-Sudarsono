import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDGzhfrg6n4uHjltR4ywHOyVEQGcBbbYf4',
    authDomain: 'spacenewstugaspab.firebaseapp.com',
    projectId: 'spacenewstugaspab',
    storageBucket: 'spacenewstugaspab.firebasestorage.app',
    messagingSenderId: '791432397196',
    appId: '1:791432397196:web:9645f0ecb7bdec8539d6a9',
    measurementId: 'G-278V3ZQD90',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDGzhfrg6n4uHjltR4ywHOyVEQGcBbbYf4',
    appId: '1:791432397196:web:9645f0ecb7bdec8539d6a9',
    messagingSenderId: '791432397196',
    projectId: 'spacenewstugaspab',
    storageBucket: 'spacenewstugaspab.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDGzhfrg6n4uHjltR4ywHOyVEQGcBbbYf4',
    appId: '1:791432397196:web:9645f0ecb7bdec8539d6a9',
    messagingSenderId: '791432397196',
    projectId: 'spacenewstugaspab',
    storageBucket: 'spacenewstugaspab.firebasestorage.app',
    iosBundleId: 'com.spacenews.spacenewsCore',
  );
}
