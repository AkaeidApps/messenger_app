import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

import 'package:vibe_chat/core/constants/route_names.dart';
import 'package:vibe_chat/data/models/user_model.dart';

class FirebaseService extends GetxService {
  static FirebaseService get instance => Get.find<FirebaseService>();

  FirebaseAuth get auth => FirebaseAuth.instance;
  FirebaseFirestore get firestore => FirebaseFirestore.instance;
  FirebaseStorage get storage => FirebaseStorage.instance;
  FirebaseMessaging get messaging => FirebaseMessaging.instance;

  User? get currentUser {
    try {
      return auth.currentUser;
    } catch (_) {
      return null;
    }
  }

  Stream<User?> get authStateChanges => auth.authStateChanges();

  bool get isLoggedIn => currentUser != null;

  Future<FirebaseService> init() async {
    _initInternal();
    return this;
  }

  Future<void> _initInternal() async {
    try {
      await Firebase.initializeApp();
      await _setupMessaging();
    } catch (e) {
      debugPrint('Firebase initialization notice: $e');
    }
  }

  Future<void> _setupMessaging() async {
    try {
      await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      final token = await messaging.getToken().timeout(
            const Duration(seconds: 3),
            onTimeout: () => null,
          );
      if (token != null && currentUser != null) {
        await _saveFcmToken(token);
      }
      messaging.onTokenRefresh.listen((token) async {
        if (currentUser != null) {
          await _saveFcmToken(token);
        }
      });
    } catch (e) {
      debugPrint('Firebase Messaging setup notice: $e');
    }
  }

  Future<void> _saveFcmToken(String token) async {
    if (currentUser == null) return;
    try {
      await firestore
          .collection('users')
          .doc(currentUser!.uid)
          .update({'fcmToken': FieldValue.arrayUnion([token])});
    } catch (_) {}
  }

  Future<void> signOut() async {
    try {
      await auth.signOut();
    } catch (_) {}
    Get.offAllNamed(RouteNames.login);
  }

  Future<void> updateOnlineStatus(bool isOnline) async {
    if (currentUser == null) return;
    try {
      await firestore.collection('users').doc(currentUser!.uid).update({
        'isOnline': isOnline,
        'lastSeen': isOnline ? null : FieldValue.serverTimestamp(),
      });
    } catch (_) {}
  }

  Future<void> createUserProfile(UserModel user) async {
    await firestore.collection('users').doc(user.id).set(user.toJson(),
        SetOptions(merge: true));
  }

  Stream<UserModel> userStream(String userId) {
    return firestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((snap) => UserModel.fromJson(snap.data() ?? {}));
  }

  Future<List<UserModel>> searchUsers(String query) async {
    if (query.isEmpty) return [];
    final snap = await firestore
        .collection('users')
        .where('name', isGreaterThanOrEqualTo: query)
        .where('name', isLessThanOrEqualTo: '$query\uffff')
        .limit(20)
        .get();
    return snap.docs
        .map((doc) => UserModel.fromJson(doc.data()))
        .toList();
  }
}
