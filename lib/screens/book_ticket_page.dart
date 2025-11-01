import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookTicketPage extends StatefulWidget {
  const BookTicketPage({super.key});

  @override
  State<BookTicketPage> createState() => _BookTicketPageState();
}

class _BookTicketPageState extends State<BookTicketPage> {
  final _trainController = TextEditingController();
  final _nameController = TextEditingController();
  final _firestore = FirebaseFirestore.instance;

  Future<void> _bookTicket() async {
    String trainNumber = _trainController.text.trim();
    String passengerName = _nameController.text.trim();

    if (trainNumber.isEmpty || passengerName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Please fill all fields")),
      );
      return;
    }

    try {
      final user = FirebaseAuth.instance.currentUser;

      await _firestore.collection('bookings').add({
        'userId': user?.uid ?? "guest",
        'trainNumber': trainNumber,
        'passengerName': passengerName,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // ✅ Show a toast-style message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("🎟 Ticket booked on train $trainNumber for $passengerName"),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(12),
          duration: const Duration(seconds: 3),
        ),
      );

      _trainController.clear();
      _nameController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Booking failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // ✅ Image behind AppBar
      appBar: AppBar(
        title: const Text("Book Ticket"),
        // ignore: deprecated_member_use
        backgroundColor: Colors.black.withOpacity(0.6),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/icons/ticket_book.png'),
            fit: BoxFit.cover, // ✅ full-screen background
          ),
        ),
        child: Container(
          // ignore: deprecated_member_use
          color: Colors.black.withOpacity(0.5), // ✅ overlay for readability
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                width: 400,
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: Colors.white.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "🎫 Book Your Train Ticket",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _trainController,
                      decoration: const InputDecoration(
                        labelText: "Train Number",
                        prefixIcon: Icon(Icons.train),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: "Passenger Name",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: _bookTicket,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                      child: const Text("Book"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
