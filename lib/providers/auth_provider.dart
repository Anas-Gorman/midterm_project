import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Each method returns null on success, or the translation key of the error.
class AuthProvider extends ChangeNotifier {
  final _auth = FirebaseAuth.instance;
  bool busy = false;
  bool _googleReady = false;

  Future<String?> login(String email, String password) => _run(
    () => _auth.signInWithEmailAndPassword(email: email, password: password),
  );

  Future<String?> signUp(String name, String email, String password) =>
      _run(() async {
        final result = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        await result.user?.updateDisplayName(name);
      });

  Future<String?> google() => _run(() async {
    if (kIsWeb) {
      await _auth.signInWithPopup(GoogleAuthProvider());
      return;
    }
    if (!_googleReady) {
      await GoogleSignIn.instance.initialize();
      _googleReady = true;
    }
    final account = await GoogleSignIn.instance.authenticate();
    await _auth.signInWithCredential(
      GoogleAuthProvider.credential(idToken: account.authentication.idToken),
    );
  });

  Future<void> logout() async {
    if (_googleReady) await GoogleSignIn.instance.signOut();
    await _auth.signOut();
    notifyListeners();
  }

  Future<String?> _run(Future<void> Function() action) async {
    busy = true;
    notifyListeners();
    String? error;
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      error = switch (e.code) {
        'invalid-credential' ||
        'wrong-password' ||
        'user-not-found' => 'err_wrong',
        'email-already-in-use' => 'err_used',
        'weak-password' => 'err_weak',
        'invalid-email' => 'err_email',
        'popup-closed-by-user' => 'cancelled',
        _ => 'err_general',
      };
    } on GoogleSignInException catch (e) {
      error = e.code == GoogleSignInExceptionCode.canceled
          ? 'cancelled'
          : 'err_general';
    } catch (_) {
      error = 'err_general';
    }
    busy = false;
    notifyListeners();
    return error;
  }
}
