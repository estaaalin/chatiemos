import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get userChanges => _auth.userChanges();

  Future<User?> signIn(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential.user;
  }

  Future<User?> register(String email, String password) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;
    if (user != null) {
      await FirebaseDatabase.instance.ref().child('users/${user.uid}').set({
        'email': user.email,
        'displayName': user.displayName ?? email.split('@').first,
        'createdAt': DateTime.now().toIso8601String(),
      });
    }
    return user;
  }

  Future<User?> registerWithProfile({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String username,
    String? avatarUrl,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;
    if (user != null) {
      await FirebaseDatabase.instance.ref().child('users/${user.uid}').set({
        'email': user.email,
        'displayName': user.displayName ?? firstName,
        'firstName': firstName,
        'lastName': lastName,
        'username': username,
        'avatarUrl': avatarUrl,
        'createdAt': DateTime.now().toIso8601String(),
      });
      // Opcional: actualizar displayName y photoURL en Firebase Auth
      await user.updateDisplayName(firstName);
      if (avatarUrl != null) {
        await user.updatePhotoURL(avatarUrl);
      }
    }
    return user;
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
