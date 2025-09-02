import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/bmi_firestore_service.dart';

class BMIGraphScreen extends StatelessWidget {
  final String userId;
  const BMIGraphScreen({Key? key, required this.userId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final BMIFirestoreService bmiService = BMIFirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly BMI Data'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Trigger a refresh by calling setState
              (context as Element).markNeedsBuild();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Test button to check all records
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () async {
                final allRecords = await bmiService.getAllBMIRecords();
                print('🔍 All BMI Records: $allRecords');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Would find ${allRecords.length} total records. Check console for details.')),
                );
              },
              child: const Text('Test: Get All BMI Records'),
            ),
          ),
          
          // Stream builder for user-specific data (disabled for now)
          Expanded(
            child: StreamBuilder<List<BMIRecord>>(
              stream: bmiService.getMonthlyBMIRecords(userId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('No BMI data found for this user.'),
                        const SizedBox(height: 16),
                        Text('Searching for userId: $userId'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () async {
                            // Add a test BMI record
                            await bmiService.addBMIRecord(userId, 25.5);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Test BMI record would be added!')),
                            );
                          },
                          child: const Text('Add Test BMI Record'),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Note: Firebase not configured yet.\nThis is a demo mode.',
                          style: TextStyle(color: Colors.orange),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }
                
                final bmiList = snapshot.data!;
                
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Found ${bmiList.length} BMI records for user: $userId',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        const Text('BMI Data (JSON):', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            bmiList.toString(),
                            style: const TextStyle(fontSize: 14, fontFamily: 'monospace'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
