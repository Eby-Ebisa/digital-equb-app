import 'package:flutter/material.dart';

void main() {
  runApp(const DigitalEqubApp());
}

class DigitalEqubApp extends StatelessWidget {
  const DigitalEqubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Equb',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        useMaterial3: true,
      ),
      home: const EqubHomeScreen(),
    );
  }
}

class EqubHomeScreen extends StatefulWidget {
  const EqubHomeScreen({super.key});

  @override
  State<EqubHomeScreen> createState() => _EqubHomeScreenState();
}

class _EqubHomeScreenState extends State<EqubHomeScreen> {
  double poolBalance = 15000.0;
  int currentRound = 3;
  final int totalRounds = 10;
  bool isKycVerified = true;

  void _recordContribution() {
    setState(() {
      poolBalance += 1500.0;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Contribution recorded (+1,500 ETB) • Receipt #EQB-309'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Equb'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              avatar: Icon(
                isKycVerified ? Icons.verified_user : Icons.warning_amber,
                size: 18,
              ),
              label: Text(isKycVerified ? 'KYC Verified' : 'Verify ID'),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Active Round Pool',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${poolBalance.toStringAsFixed(0)} ETB',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Round $currentRound of $totalRounds • Weekly Cycle'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Trust & Audit Safeguards',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const ListTile(
              leading: Icon(Icons.receipt_long),
              title: Text('Immutable Ledger & Payment Ref'),
              subtitle: Text('Every deposit & payout logs a verified reference'),
            ),
            const ListTile(
              leading: Icon(Icons.casino),
              title: Text('Auditable Draw & Payout Proof'),
              subtitle: Text('Eligible active contributors only • Public draw log'),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: _recordContribution,
              icon: const Icon(Icons.add_card),
              label: const Text('Contribute 1,500 ETB (Test Ledger)'),
            ),
          ],
        ),
      ),
    );
  }
}