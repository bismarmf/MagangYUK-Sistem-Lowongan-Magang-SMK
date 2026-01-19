import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign up with email and password
  Future<UserModel?> signUp({
    required String email,
    required String password,
    required String name,
    required String role,
    String? phone,
    String? school,
    String? major,
    String? grade,
  }) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;
      if (user != null) {
        // Create user document in Firestore
        UserModel newUser = UserModel(
          id: user.uid,
          email: email,
          name: name,
          role: role,
          phone: phone,
          school: school,
          major: major,
          grade: grade,
          createdAt: DateTime.now(),
        );

        await _firestore.collection('users').doc(user.uid).set(newUser.toMap());
        return newUser;
      }
      return null;
    } catch (e) {
      print('Error signing up: $e');
      rethrow;
    }
  }

  // Sign in with email and password
  Future<UserModel?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      print('[AuthService] Starting sign in for email: $email');

      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;
      print(
        '[AuthService] Firebase Auth sign in successful. UID: ${user?.uid}',
      );

      if (user != null) {
        DocumentSnapshot doc = await _firestore
            .collection('users')
            .doc(user.uid)
            .get();

        print(
          '[AuthService] Checking Firestore for user doc. Exists: ${doc.exists}',
        );

        if (doc.exists) {
          final userData = UserModel.fromMap(
            doc.data() as Map<String, dynamic>,
            doc.id,
          );
          print(
            '[AuthService] User found in Firestore. Role: ${userData.role}',
          );
          return userData;
        } else {
          print(
            '[AuthService] User not in Firestore. Creating new document...',
          );
          // Jika user belum ada di Firestore, buat document baru
          // (untuk backward compatibility dengan user yang terdaftar via Firebase Auth)
          UserModel newUser = UserModel(
            id: user.uid,
            email: user.email ?? email,
            name: user.displayName ?? 'User',
            role: 'student', // default role
            phone: null,
            school: null,
            major: null,
            grade: null,
            createdAt: DateTime.now(),
          );

          await _firestore
              .collection('users')
              .doc(user.uid)
              .set(newUser.toMap());

          print('[AuthService] New user document created successfully');
          return newUser;
        }
      }

      print('[AuthService] Sign in failed: user is null');
      return null;
    } catch (e) {
      print('[AuthService] Error signing in: $e');
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      print('Error signing out: $e');
      rethrow;
    }
  }

  // Get user data
  Future<UserModel?> getUserData(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(uid)
          .get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      print('Error getting user data: $e');
      return null;
    }
  }

  // Update user profile
  Future<void> updateUserProfile({
    required String uid,
    String? name,
    String? phone,
    String? school,
    String? major,
    String? grade,
    String? address,
    String? photoUrl,
  }) async {
    try {
      Map<String, dynamic> updates = {};
      if (name != null) updates['name'] = name;
      if (phone != null) updates['phone'] = phone;
      if (school != null) updates['school'] = school;
      if (major != null) updates['major'] = major;
      if (grade != null) updates['grade'] = grade;
      if (address != null) updates['address'] = address;
      if (photoUrl != null) updates['photoUrl'] = photoUrl;

      await _firestore.collection('users').doc(uid).update(updates);
    } catch (e) {
      print('Error updating user profile: $e');
      rethrow;
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      print('Error resetting password: $e');
      rethrow;
    }
  }
}
