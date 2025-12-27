import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital ID Card',
      theme: ThemeData(useMaterial3: true),
      home: const DigitalIDCard(),
    );
  }
}

class DigitalIDCard extends StatelessWidget {
  const DigitalIDCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background color of the main screen (Light Purple/White mix)
      backgroundColor: const Color(0xFFFDF7FD),
      appBar: AppBar(
        title: const Text(
          'Digital ID Card',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        // Custom color to match the teal/blue-grey in the image
        backgroundColor: const Color(0xFF5C7E91),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // The Main Card Component
                Card(
                  elevation: 4,
                  // Color of the card itself (Very light purple)
                  color: const Color(0xFFF6F1F8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(color: Colors.grey.shade300, width: 0.5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 30.0,
                      horizontal: 10.0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 1. Profile Image
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                          ),
                          child: const CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage('/assets/profile.jpg'),
                            backgroundColor: Colors.transparent,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 2. Name Text
                        const Text(
                          'Mofijur Rahman',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 8),

                        // 3. Department Info Text
                        Text(
                          'Batch: 53rd, Department of CSE',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 20),

                        // 4. Divider
                        const Divider(
                          thickness: 0.8,
                          color: Colors.grey,
                          indent: 0,
                          endIndent: 0,
                        ),

                        // 5. Contact Info using ListTiles
                        const ListTile(
                          leading: Icon(
                            Icons.person_outline,
                            color: Colors.black54,
                          ),
                          title: Text("ID: 0182320012101099"),
                          dense: true, // Makes the tile slightly more compact
                        ),

                        const ListTile(
                          leading: Icon(
                            Icons.email_outlined,
                            color: Colors.black54,
                          ),
                          title: Text("Email: mofijurrahman2023@gmail.com"),
                          dense: true,
                        ),

                        const ListTile(
                          leading: Icon(
                            Icons.phone_outlined,
                            color: Colors.black54,
                          ),
                          title: Text("Phone: +8801779740852"),
                          dense: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
