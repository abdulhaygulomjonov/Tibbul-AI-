import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical AI'),
        actions: const [Padding(padding: EdgeInsets.all(16), child: Icon(Icons.health_and_safety_outlined))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 36),
          const Text('MEDICAL INTELLIGENCE', style: TextStyle(color: Color(0xFF54CDB7), letterSpacing: 2, fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(height: 18),
          Text('Medical knowledge,\nmade more accessible.', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, height: 1.12)),
          const SizedBox(height: 16),
          const Text('A research and education platform foundation. The AI model is not connected yet.', style: TextStyle(color: Colors.white70, height: 1.5)),
          const SizedBox(height: 32),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                Icon(Icons.science_outlined, color: Color(0xFF54CDB7), size: 30),
                SizedBox(height: 12),
                Text('Development foundation', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('The backend and model integration will be added in subsequent phases.', style: TextStyle(color: Colors.white70, height: 1.45)),
              ]),
            ),
          ),
          const SizedBox(height: 18),
          const Text('Not for diagnosis, treatment, medication decisions, or emergencies. Do not enter identifiable patient information.', style: TextStyle(color: Colors.white54, fontSize: 12, height: 1.5)),
        ],
      ),
    );
  }
}
