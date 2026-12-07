import 'package:firebase_core/firebase_core.dart';

/// The offline demo compiles with this stub. The FlutterFire CLI replaces it
/// with the client settings for the team's selected Firebase project.
abstract final class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => throw UnsupportedError(
    'Run flutterfire configure to generate lib/firebase_options.dart.',
  );
}
