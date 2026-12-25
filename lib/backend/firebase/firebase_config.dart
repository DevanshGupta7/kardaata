import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDK-gkegGsWAUSZvJrHx-JiGA2Oe2MWMfs",
            authDomain: "kardaata-data.firebaseapp.com",
            projectId: "kardaata-data",
            storageBucket: "kardaata-data.firebasestorage.app",
            messagingSenderId: "52950053209",
            appId: "1:52950053209:web:3bb0d74e16a8b77e2e1c48",
            measurementId: "G-GE27S5D943"));
  } else {
    await Firebase.initializeApp();
  }
}
