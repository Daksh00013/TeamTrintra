import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // 1. Simulated OTP Request (Bypasses Google Billing)
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required Function(String error) onError,
    required Function() onCodeSent,
  }) async {
    // Simulate network delay for sending SMS
    await Future.delayed(const Duration(seconds: 2));
    onCodeSent();
  }

  // 2. Simulated OTP Verification + Real Anonymous Login
  Future<UserCredential?> signInWithOTP(String smsCode) async {
    // Check if they typed our secret test code
    if (smsCode == '123456') {
      // Secretly log them in Anonymously so they get a real UID for Firestore
      return await _auth.signInAnonymously();
    } else {
      throw Exception('Invalid OTP. Please use 123456 for testing.');
    }
  }

  // 3. Save User Profile to REAL Firestore Database
  Future<void> saveUserProfile({
    required String uid,
    required String name,
    required String lpgId,
    required String userType,
    required String pppId,
    required String company,
    required String phone,
    String? fccai,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'name': name,
      'lpgId': lpgId,
      'userType': userType,
      'pppId': pppId,
      if (fccai != null && fccai.isNotEmpty) 'FCCAI': fccai,
      'company': company,
      'phone': phone,
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // 4. Check if user is already logged in
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // 5. Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
