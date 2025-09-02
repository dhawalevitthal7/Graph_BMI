// import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/bmi_record_model.dart';

class BMIFirestoreService {
  // final _collection = FirebaseFirestore.instance.collection('Graph_BMI');

  Future<void> addBMIRecord(String userId, double bmiValue) async {
    try {
      // TODO: Uncomment when Firebase is set up
      // await _collection.add({
      //   'userId': userId,
      //   'bmi': bmiValue,
      //   'timestamp': FieldValue.serverTimestamp(),
      // });
      print('✅ BMI Record would be saved: $bmiValue for user: $userId');
    } catch (e) {
      print('❌ Error saving BMI: $e');
    }
  }

  Stream<List<BMIRecord>> getMonthlyBMIRecords(String userId) {
    print('🔍 Would fetch BMI records for user: $userId');
    
    // TODO: Uncomment when Firebase is set up
    // final now = DateTime.now();
    // final firstDayOfMonth = DateTime(now.year, now.month, 1);
    // return _collection
    //   .where('userId', isEqualTo: userId)
    //   .where('timestamp', isGreaterThanOrEqualTo: firstDayOfMonth)
    //   .orderBy('timestamp')
    //   .snapshots()
    //   .map((snapshot) {
    //     print('📊 Found ${snapshot.docs.length} BMI records');
    //     return snapshot.docs.map((doc) {
    //       print('📝 BMI Record: ${doc.data()}');
    //       return BMIRecord.fromJson(doc.data() as Map<String, dynamic>, doc.id);
    //     }).toList();
    //   });
    
    // Return empty stream for now
    return Stream.value([]);
  }

  // Test method to get all records for debugging
  Future<List<Map<String, dynamic>>> getAllBMIRecords() async {
    try {
      print('🔍 Would fetch all BMI records from collection');
      // TODO: Uncomment when Firebase is set up
      // final snapshot = await _collection.get();
      // print('🔍 Total BMI records in collection: ${snapshot.docs.length}');
      // return snapshot.docs.map((doc) => {
      //   'id': doc.id,
      //   ...doc.data() as Map<String, dynamic>
      // }).toList();
      return [];
    } catch (e) {
      print('❌ Error fetching all BMI records: $e');
      return [];
    }
  }
