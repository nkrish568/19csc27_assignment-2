import 'package:flutter/material.dart';

class LiveStatusPage extends StatefulWidget {
  const LiveStatusPage({super.key});

  @override
  State<LiveStatusPage> createState() => _LiveStatusPageState();
}

class _LiveStatusPageState extends State<LiveStatusPage> {
  final TextEditingController _trainController = TextEditingController();
  String _statusMessage = "";

  String _getTrainStatus(String trainNumber) {
    switch (trainNumber.trim()) {
      case "12623":
        return "🚆 Train 12623 - Chennai-Trivandrum Mail Express\n"
            "Status: ✅ On Time\n"
            "Last Location: Chennai Central\n"
            "ETA: 10:30 AM";
      case "12007":
        return "🚄 Train 12007 - Chennai-Mysore Shatabdi Express\n"
            "Status: ⚠️ Delayed by 15 mins\n"
            "Last Location: Katpadi Junction\n"
            "ETA: 11:45 AM";
      case "16236":
        return "🚂 Train 16236 - Mysore-Tuticorin Express\n"
            "Status: ⏰ Delayed by 6 mins\n"
            "Last Location: Virudhunagar Junction\n"
            "ETA: 11:45 AM";
      default:
        return "🚉 Train $trainNumber - Data not available.\nPlease check the train number.";
    }
  }

  void _checkStatus() {
    setState(() {
      _statusMessage = _getTrainStatus(_trainController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // ✅ Image behind AppBar
      appBar: AppBar(
        title: const Text("Live Train Status"),
        // ignore: deprecated_member_use
        backgroundColor: Colors.black.withOpacity(0.6),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/icons/train_status.png'),
            fit: BoxFit.cover, // ✅ full screen fit
          ),
        ),
        child: Container(
          // ignore: deprecated_member_use
          color: Colors.black.withOpacity(0.5), // ✅ dark overlay
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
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
                      "🔍 Check Train Status",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _trainController,
                      decoration: const InputDecoration(
                        labelText: "Enter Train Number",
                        prefixIcon: Icon(Icons.train),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _checkStatus,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        textStyle: const TextStyle(fontSize: 18),
                      ),
                      child: const Text("Check Status"),
                    ),
                    const SizedBox(height: 25),
                    if (_statusMessage.isNotEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: Text(
                          _statusMessage,
                          style: const TextStyle(fontSize: 16, color: Colors.black87),
                        ),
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
