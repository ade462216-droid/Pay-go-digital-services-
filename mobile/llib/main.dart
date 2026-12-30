import 'package:flutter/material.dart';

void main() {
  runApp(const PayGoApp());
}

class PayGoApp extends StatelessWidget {
  const PayGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PAY GO',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const gold = Color(0xFFFFD700);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'PAY GO',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to PAY GO',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text('Your digital financial services platform'),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color(0xFF302500),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: gold),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ACCOUNT BALANCE'),
                  SizedBox(height: 15),
                  Text(
                    '₦ 0.00',
                    style: TextStyle(
                      color: gold,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Demo display - no real funds'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Our Services',
              style: TextStyle(
                color: gold,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [
                service(Icons.phone_android, 'Buy Airtime'),
                service(Icons.wifi, 'Buy Data'),
                service(Icons.bolt, 'Electricity'),
                service(Icons.swap_horiz, 'Transfers'),
                service(Icons.receipt, 'Transactions'),
                service(Icons.person, 'My Account'),
              ],
            ),
            const SizedBox(height: 25),
            const Center(
              child: Text(
                'PAY GO DIGITAL SERVICES',
                style: TextStyle(color: gold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget service(IconData icon, String name) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        border: Border.all(color: gold),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: gold, size: 35),
          const SizedBox(height: 12),
          Text(name),
          const SizedBox(height: 5),
          const Text(
            'Coming soon',
            style: TextStyle(color: Colors.white54, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
