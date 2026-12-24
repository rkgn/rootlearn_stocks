import 'package:firebase_core/firebase_core.dart';

/// Initializes Firebase when native config files are present.
/// Returns false when the owner has not added google-services files yet.
Future<bool> initializeFirebaseIfPossible() async {
  try {
    if (Firebase.apps.isNotEmpty) return true;
    await Firebase.initializeApp();
    return true;
  } on Object {
    return false;
  }
}
