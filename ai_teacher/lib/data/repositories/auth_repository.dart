import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../core/config/app_config.dart';
import '../../core/constants/enums.dart';
import '../models/app_user.dart';
import '../seed/demo_seed.dart';

class AuthRepository {
  AuthRepository(this._config);

  final AppConfig _config;
  AppUser? _current;

  AppUser? get currentUser => _current;

  Future<AppUser> login({
    required String email,
    required String password,
    required UserRole role,
  }) async {
    if (_config.useFirebase) {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final uid = cred.user!.uid;
      final collection = _collectionFor(role);
      final snap =
          await FirebaseFirestore.instance.collection(collection).doc(uid).get();
      if (snap.exists) {
        _current = AppUser.fromMap(uid, snap.data()!);
        return _current!;
      }
      _current = AppUser(
        id: uid,
        name: cred.user!.displayName ?? email.split('@').first,
        email: email,
        role: role,
      );
      await FirebaseFirestore.instance
          .collection(collection)
          .doc(uid)
          .set(_current!.toMap());
      return _current!;
    }

    final normalized = email.trim().toLowerCase();
    if (password != 'demo1234') {
      throw Exception('Wrong password. Demo password is demo1234.');
    }
    if (normalized == DemoSeed.student.email && role == UserRole.student) {
      _current = DemoSeed.student;
    } else if (normalized == DemoSeed.parent.email && role == UserRole.parent) {
      _current = DemoSeed.parent;
    } else if (normalized == DemoSeed.admin.email && role == UserRole.admin) {
      _current = DemoSeed.admin;
    } else {
      _current = AppUser(
        id: 'local-${role.name}',
        name: email.split('@').first,
        email: email,
        role: role,
        childIds: role == UserRole.parent ? [DemoSeed.studentId] : const [],
      );
    }
    return _current!;
  }

  Future<void> logout() async {
    _current = null;
    if (_config.useFirebase) {
      await FirebaseAuth.instance.signOut();
    }
  }

  String _collectionFor(UserRole role) {
    switch (role) {
      case UserRole.student:
        return 'students';
      case UserRole.parent:
        return 'parents';
      case UserRole.admin:
        return 'admins';
    }
  }
}
