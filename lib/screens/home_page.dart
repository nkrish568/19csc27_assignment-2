import 'package:flutter/material.dart';
import 'book_ticket_page.dart';
import 'live_status_page.dart';
import 'my_bookings_page.dart';
import 'login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // ✅ allows image to fill behind the AppBar
      appBar: AppBar(
        // ignore: deprecated_member_use
        backgroundColor: Colors.black.withOpacity(0.6), // semi-transparent for visibility
        title: const Text("Railway Tracking App"),
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      // ✅ Full-screen background image
      body: Container(
        width: double.infinity,
        height: double.infinity, // ensures full browser height
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/icons/train.png'),
            fit: BoxFit.cover, // ✅ fills the entire screen
          ),
        ),

        // ✅ Content overlay
        child: Container(
          // ignore: deprecated_member_use
          color: Colors.black.withOpacity(0.4), // optional dark overlay for contrast
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text("🚆 Live Train Status"),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LiveStatusPage()),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text("🎟 Book Ticket"),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BookTicketPage()),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text("📋 My Bookings"),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MyBookingsPage()),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
