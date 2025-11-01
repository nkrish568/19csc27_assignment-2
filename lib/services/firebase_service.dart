import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // 🔹 Register user
  Future<String?> registerUser(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return "success";
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Error: $e";
    }
  }

  // 🔹 Login user
  Future<String?> loginUser(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return "success";
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Error: $e";
    }
  }

  // 🔹 Logout
  Future<void> logoutUser() async {
    await _auth.signOut();
  }

  // 🔹 Add booking
  Future<bool> addBooking(String trainNumber, String passengerName) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      await _firestore.collection("bookings").add({
        "userId": user.uid,
        "trainNumber": trainNumber,
        "passengerName": passengerName,
        "timestamp": FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      print("Error adding booking: $e");
      return false;
    }
  }

  // 🔹 Fetch current user bookings
  Stream<QuerySnapshot> getUserBookings() {
    final user = _auth.currentUser;
    return _firestore
        .collection("bookings")
        .where("userId", isEqualTo: user?.uid)
        .orderBy("timestamp", descending: true)
        .snapshots();
  }

  // 🔹 Check if user logged in
  User? get currentUser => _auth.currentUser;
}
