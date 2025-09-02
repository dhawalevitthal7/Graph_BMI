import 'package:flutter/material.dart';
import 'package:pretty_gauge/pretty_gauge.dart';
import '../models/fitness_result_model.dart';
import '../widgets/info_card.dart';
import 'bmi_graph_screen.dart';

class ResultScreen extends StatelessWidget {
  final FitnessResult result;

  const ResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Result'),
        actions: [
          IconButton(
            icon: const Icon(Icons.show_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const BMIGraphScreen(userId: "test_user_123"),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔄 BMI PrettyGauge Card
          Card(
            elevation: 6,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "BMI Score",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  PrettyGauge(
                    gaugeSize: 250,
                    minValue: 0,
                    maxValue: 40,
                    segments: [
                      GaugeSegment('Underweight', 18.5, Colors.red),
                      GaugeSegment('Normal', 6.4, Colors.green),
                      GaugeSegment('Overweight', 5, Colors.orange),
                      GaugeSegment('Obese', 10.1, Colors.pink),
                    ],
                    currentValue: result.bmi['value'].toDouble(),
                    needleColor: Colors.blue,
                    valueWidget: Text(
                      result.bmi['value'].toStringAsFixed(1),
                      style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    result.bmi['category'],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: _getBmiColor(result.bmi['value'].toDouble()),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    result.bmi['message'],
                    style: const TextStyle(fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          // ✅ Body Fat
          Center(
            child: InfoCard(
              title: "Body Fat",
              value: "${result.bodyFat['percentage']}%",
              message: result.bodyFat['message'],
              imageUrl: result.bodyFatImageUrl,
            ),
          ),

          // ✅ Strength
          Center(
            child: InfoCard(
              title: "Strength",
              value: result.strength['category'],
              message: result.strength['message'],
              imageUrl: result.strengthImageUrl,
            ),
          ),

          // ✅ Weight Progress
          Center(
            child: InfoCard(
              title: "Progress",
              value: "${result.weightProgress['progress_percentage']}%",
              message: result.weightProgress['message'],
              imageUrl: result.weightProgressImageUrl,
            ),
          ),

          const SizedBox(height: 16),

          // ✅ Milestones
          const Text("Milestones", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ...result.milestones.map((milestone) => Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Image.network(
                milestone['image'] ?? '',
                height: 50,
                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
              ),
              title: Text("Progress: ${milestone['percent']}%"),
            ),
          )),
        ],
      ),
    );
  }

  // 🔥 BMI status color logic
  Color _getBmiColor(double value) {
    if (value < 18.5) return Colors.red;
    if (value < 25) return Colors.green;
    if (value < 30) return Colors.orange;
    return Colors.blue;
  }
}
