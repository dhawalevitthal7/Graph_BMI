import 'package:flutter/material.dart';
import '../services/fitness_api_service.dart';
import '../services/bmi_firestore_service.dart';
import '../models/fitness_result_model.dart';
import 'result_screen.dart';

class InputScreen extends StatefulWidget {
  static String routeName = 'Input_screen';
  static String routePath = '/inputScreen';

  const InputScreen({Key? key}) : super(key: key);

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  final BMIFirestoreService _bmiService = BMIFirestoreService();

  final Map<String, String> formData = {
    "gender": "",
    "age": "",
    "height": "",
    "starting_weight": "",
    "target_weight": "",
    "current_weight": "",
    "exercise_type": "",
    "sets": "",
    "reps": "",
    "weight_lifted": "",
    "waist_circumference": "",
    "neck_circumference": "",
    "hips_circumference": "",
  };

  bool isLoading = false;

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => isLoading = true);
      try {
        final FitnessResult result =
        await FitnessApiService.submitFitnessData(formData);
        
        // Save BMI to Firestore
        final bmiValue = result.bmi['value']?.toDouble() ?? 0.0;
        const userId = "test_user_123"; // Replace with actual user ID
        await _bmiService.addBMIRecord(userId, bmiValue);
        
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ResultScreen(result: result)),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      } finally {
        setState(() => isLoading = false);
      }
    }
  }

  Widget _buildDropdown({
    required String label,
    required String field,
    required List<String> options,
  }) {
    return DropdownButtonFormField<String>(
      value: formData[field]!.isEmpty ? null : formData[field],
      decoration: InputDecoration(labelText: label),
      items: options
          .map((val) => DropdownMenuItem(value: val, child: Text(val)))
          .toList(),
      onChanged: (val) => setState(() => formData[field] = val ?? ''),
      validator: (val) => val == null || val.isEmpty ? 'Required' : null,
    );
  }

  Widget _buildTextField(String field, String label) {
    return TextFormField(
      initialValue: formData[field],
      decoration: InputDecoration(labelText: label),
      keyboardType: TextInputType.number,
      onChanged: (val) => formData[field] = val,
      validator: (val) => val == null || val.isEmpty ? 'Required' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Tracking'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Section(
                title: "Body Stats",
                children: [
                  _buildDropdown(
                    label: 'Gender',
                    field: 'gender',
                    options: ['male', 'female'],
                  ),
                  _buildTextField('age', 'Age'),
                  _buildTextField('height', 'Height (cm)'),
                  _buildTextField('current_weight', 'Current Weight (kg)'),
                  _buildTextField('starting_weight', 'Starting Weight'),
                  _buildTextField('target_weight', 'Target Weight'),
                ],
              ),
              const SizedBox(height: 16),
              Section(
                title: "Body Measurements",
                children: [
                  _buildTextField('waist_circumference', 'Waist (cm)'),
                  _buildTextField('neck_circumference', 'Neck (cm)'),
                  _buildTextField('hips_circumference', 'Hips (cm)'),
                ],
              ),
              const SizedBox(height: 16),
              Section(
                title: "Workout Preferences",
                children: [
                  _buildDropdown(
                    label: 'Exercise Type',
                    field: 'exercise_type',
                    options: [
                      'chest',
                      'legs',
                      'back',
                      'arms',
                      'shoulders',
                      'cardio',
                    ],
                  ),
                  _buildTextField('sets', 'Sets'),
                  _buildTextField('reps', 'Reps'),
                  _buildTextField('weight_lifted', 'Weight Lifted (kg)'),
                ],
              ),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton(
                  onPressed: isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 40),
                    backgroundColor: Colors.green,
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Track Your Fitness'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Section extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const Section({Key? key, required this.title, required this.children})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green)),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }
}
