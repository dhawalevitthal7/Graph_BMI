class FitnessResult {
  final Map<String, dynamic> bmi;
  final Map<String, dynamic> bodyFat;
  final Map<String, dynamic> strength;
  final Map<String, dynamic> weightProgress;
  final List<Map<String, dynamic>> milestones;

  FitnessResult({
    required this.bmi,
    required this.bodyFat,
    required this.strength,
    required this.weightProgress,
    required this.milestones,
  });

  factory FitnessResult.fromJson(Map<String, dynamic> json) {
    return FitnessResult(
      bmi: json['bmi'] ?? {},
      bodyFat: json['body_fat'] ?? {},
      strength: json['strength'] ?? {},
      weightProgress: json['weight_progress'] ?? {},
      milestones: List<Map<String, dynamic>>.from(json['weight_progress']['milestones'] ?? []),
    );
  }

  String? get bodyFatImageUrl => bodyFat['image_url'];
  String? get strengthImageUrl => strength['image_url'];
  String? get weightProgressImageUrl => weightProgress['image_url'];
}
