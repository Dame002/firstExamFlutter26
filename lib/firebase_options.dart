import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => web;

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAjb2UJUTo5luzh-ddUoZ3bhdq5DXpcwLk',
    authDomain: 'exam-flutter-43ff8.firebaseapp.com',
    projectId: 'exam-flutter-43ff8',
    storageBucket: 'exam-flutter-43ff8.firebasestorage.app',
    messagingSenderId: '379916567027',
    appId: '1:379916567027:web:da5acedaada6eafd5f5286',
  );
}