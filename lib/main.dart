import 'package:flutter/material.dart';
import 'sections/section1.dart';
import 'sections/section2.dart';
import 'sections/section3.dart';
import 'sections/section4.dart';
import 'sections/section5.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 6',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const LabMenu(),
    );
  }
}

class LabMenu extends StatelessWidget {
  const LabMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 6 – Menu')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Section 1 – Understanding State'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section1Screen()),
            ),
          ),
          ListTile(
            title: const Text('Section 2 – Utilizing setState'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section2Screen()),
            ),
          ),
          ListTile(
            title: const Text('Section 3 – Lifting State Up'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section3Screen()),
            ),
          ),
          ListTile(
            title: const Text('Section 4 – Provider'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section4Screen()),
            ),
          ),

          ListTile(
            title: const Text('Section 5 – Optional / Refactoring'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section5Screen()),
            ),
          ),
        ],
      ),
    );
  }
}
