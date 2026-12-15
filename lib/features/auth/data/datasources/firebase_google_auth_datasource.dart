import 'dart:io';

import 'package:nodorap/core/core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

/// Everything this app needs out of a Google sign-in: the Firebase ID
/// token to exchange with the backend (ADR-0029) plus the identity fields
/// used for display before any backend profile exists.
class FirebaseGoogleSignInResult {
  const FirebaseGoogleSignInResult({
    required this.firebaseIdToken,
    required this.uid,
    required this.email,
    this.displayName,
    this.photoUrl,
  });

  final String firebaseIdToken;
  final String uid;
  final String email;
  final String? displayName;
  final String? photoUrl;
}

/// Wraps `google_sign_in` (identity picker) and `firebase_auth` (actual
/// Firebase session) behind the one call this feature needs. Kept
/// separate from [AuthRepository] so the repository stays testable
/// against a fake of this, without touching either SDK.
@lazySingleton
class FirebaseGoogleAuthDatasource {
  FirebaseGoogleAuthDatasource(this._firebaseAuth, this._flavor);

  final FirebaseAuth _firebaseAuth;
  final Flavor _flavor;

  Future<void>? _googleSignInInit;

  /// `GoogleSignIn.instance.initialize` must be called exactly once before
  /// any other method on it — this makes repeated calls from here safe.
  ///
  /// `clientId` is passed explicitly (rather than left for the plugin to
  /// read `GIDClientID` from `Info.plist`) because this app has one iOS
  /// client ID per flavor/bundle ID, and `Info.plist` is a single static
  /// file shared by every flavor's build. On Android this is ignored —
  /// the OAuth client there is matched by SHA-1 via `google-services.json`.
  Future<void> _ensureGoogleSignInInitialized() {
    return _googleSignInInit ??= GoogleSignIn.instance.initialize(
      clientId: Platform.isIOS
          ? FirebaseEnvironmentOptions.forEnvironment(_flavor.name).iosClientId
          : null,
    );
  }

  /// Runs the Google account picker, then signs the result into Firebase.
  /// Returns null if the user closed the picker without choosing an
  /// account — every other failure throws.
  Future<FirebaseGoogleSignInResult?> signIn() async {
    await _ensureGoogleSignInInitialized();

    final GoogleSignInAccount account;
    try {
      account = await GoogleSignIn.instance.authenticate();
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      throw AppException.server(message: e.description ?? e.code.name);
    }

    final googleIdToken = account.authentication.idToken;
    if (googleIdToken == null) {
      throw const AppException.server(
        message: 'Google did not return an ID token',
      );
    }

    final credential = GoogleAuthProvider.credential(idToken: googleIdToken);

    final UserCredential userCredential;
    try {
      userCredential = await _firebaseAuth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw AppException.server(message: e.message ?? e.code);
    }

    final user = userCredential.user;
    if (user == null) {
      throw const AppException.server(
        message: 'Firebase did not return a user after sign-in',
      );
    }

    final firebaseIdToken = await user.getIdToken();
    if (firebaseIdToken == null) {
      throw const AppException.server(
        message: 'Firebase did not return an ID token after sign-in',
      );
    }

    return FirebaseGoogleSignInResult(
      firebaseIdToken: firebaseIdToken,
      uid: user.uid,
      email: user.email ?? account.email,
      displayName: user.displayName ?? account.displayName,
      photoUrl: user.photoURL ?? account.photoUrl,
    );
  }

  Future<void> signOut() async {
    // A session restored from secure storage on cold start never calls
    // Google's `authenticate`, so `initialize` may not have run yet this
    // launch — it's required before `signOut` too.
    await _ensureGoogleSignInInitialized();
    await Future.wait([
      _firebaseAuth.signOut(),
      GoogleSignIn.instance.signOut(),
    ]);
  }
}
