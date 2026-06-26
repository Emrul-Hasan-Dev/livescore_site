// File generated based on Firebase Console configuration
// Project: livescore-3b0a4

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // ===== Web Config =====
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCuv5cAoAdoQwzTSM4IM3QnArjerUDumew',
    authDomain: 'livescore-3b0a4.firebaseapp.com',
    projectId: 'livescore-3b0a4',
    storageBucket: 'livescore-3b0a4.firebasestorage.app',
    messagingSenderId: '826114886065',
    appId: '1:826114886065:web:b9749da83852e6f77f1590',
    measurementId: 'G-ZBD25736R9',
  );

  // ===== Android Config =====
  // google-services.json থেকে নেওয়া হয়েছে
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCuv5cAoAdoQwzTSM4IM3QnArjerUDumew',
    authDomain: 'livescore-3b0a4.firebaseapp.com',
    projectId: 'livescore-3b0a4',
    storageBucket: 'livescore-3b0a4.firebasestorage.app',
    messagingSenderId: '826114886065',
    appId: '1:826114886065:android:7ee978bc97635b5a7f1590',
  );

  // ===== iOS Config =====
  // iOS app যোগ করলে এখানে iOS config বসাবেন
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCuv5cAoAdoQwzTSM4IM3QnArjerUDumew',
    authDomain: 'livescore-3b0a4.firebaseapp.com',
    projectId: 'livescore-3b0a4',
    storageBucket: 'livescore-3b0a4.firebasestorage.app',
    messagingSenderId: '826114886065',
    appId: '1:826114886065:android:7ee978bc97635b5a7f1590',
  );
}