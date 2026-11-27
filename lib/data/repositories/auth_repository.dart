import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

import 'package:vibe_chat/core/services/firebase_service.dart';
import 'package:vibe_chat/data/models/user_model.dart';

class AuthRepository {
  final FirebaseService _firebase = FirebaseService.instance;

  Future<UserCredential> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return await _firebase.auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> registerWithEmailPassword({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final cred = await _firebase.auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await cred.user?.updateDisplayName(fullName);
    return cred;
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return null;
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      return await _firebase.auth.signInWithCredential(credential);
    } catch (e) {
      rethrow;
    }
  }

  Future<UserCredential?> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();
      if (result.status != LoginStatus.success) return null;
      final OAuthCredential credential =
          FacebookAuthProvider.credential(result.accessToken!.tokenString);
      return await _firebase.auth.signInWithCredential(credential);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await _firebase.auth.sendPasswordResetEmail(email: email);
  }

  Future<void> saveUserProfile(UserModel user) async {
    await _firebase.createUserProfile(user);
  }

  Stream<UserModel> currentUserStream() {
    return _firebase.auth.authStateChanges().asyncMap((user) async {
      if (user == null) {
        return UserModel.empty;
      }
      final snap = await _firebase.firestore
          .collection('users')
          .doc(user.uid)
          .get();
      if (snap.exists) {
        return UserModel.fromJson(snap.data()!);
      }
      return UserModel.fromFirebaseUser(user);
    });
  }

  Future<void> signOut() async {
    await GoogleSignIn().signOut();
    await FacebookAuth.instance.logOut();
    await _firebase.signOut();
  }
}
