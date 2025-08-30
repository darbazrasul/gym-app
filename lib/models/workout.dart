class Workout {
  final String id;
  final String name;
  final String description;
  final String videoUrl;
  final String youtubeUrl; // YouTube embed URL
  final String formInstructions;
  final int sets;
  final int reps;
  final String muscleGroup;
  final String difficulty;
  final int duration; // in minutes
  final int restTime; // rest time in seconds between sets
  final String equipment;
  final List<String> tips;

  Workout({
    required this.id,
    required this.name,
    required this.description,
    required this.videoUrl,
    required this.youtubeUrl,
    required this.formInstructions,
    required this.sets,
    required this.reps,
    required this.muscleGroup,
    required this.difficulty,
    required this.duration,
    required this.restTime,
    required this.equipment,
    required this.tips,
  });

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      videoUrl: json['videoUrl'],
      youtubeUrl: json['youtubeUrl'] ?? '',
      formInstructions: json['formInstructions'],
      sets: json['sets'],
      reps: json['reps'],
      muscleGroup: json['muscleGroup'],
      difficulty: json['difficulty'],
      duration: json['duration'],
      restTime: json['restTime'] ?? 60, // Default 60 seconds rest
      equipment: json['equipment'],
      tips: List<String>.from(json['tips']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'videoUrl': videoUrl,
      'youtubeUrl': youtubeUrl,
      'formInstructions': formInstructions,
      'sets': sets,
      'reps': reps,
      'muscleGroup': muscleGroup,
      'difficulty': difficulty,
      'duration': duration,
      'restTime': restTime,
      'equipment': equipment,
      'tips': tips,
    };
  }
}
