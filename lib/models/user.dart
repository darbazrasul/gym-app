class User {
  final String id;
  final String name;
  final String email;
  final String membershipType; // beginner, intermediate, advanced
  final String trainerId;
  final bool hasActiveCourse;
  final String currentCourse;
  final List<String> completedWorkouts;
  final List<String> attendanceDates;
  final Map<String, dynamic> progress; // weight, body measurements, etc.
  final DateTime joinDate;
  final String profileImage;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.membershipType,
    required this.trainerId,
    required this.hasActiveCourse,
    required this.currentCourse,
    required this.completedWorkouts,
    required this.attendanceDates,
    required this.progress,
    required this.joinDate,
    required this.profileImage,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      membershipType: json['membershipType'],
      trainerId: json['trainerId'],
      hasActiveCourse: json['hasActiveCourse'],
      currentCourse: json['currentCourse'],
      completedWorkouts: List<String>.from(json['completedWorkouts']),
      attendanceDates: List<String>.from(json['attendanceDates']),
      progress: Map<String, dynamic>.from(json['progress']),
      joinDate: DateTime.parse(json['joinDate']),
      profileImage: json['profileImage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'membershipType': membershipType,
      'trainerId': trainerId,
      'hasActiveCourse': hasActiveCourse,
      'currentCourse': currentCourse,
      'completedWorkouts': completedWorkouts,
      'attendanceDates': attendanceDates,
      'progress': progress,
      'joinDate': joinDate.toIso8601String(),
      'profileImage': profileImage,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? membershipType,
    String? trainerId,
    bool? hasActiveCourse,
    String? currentCourse,
    List<String>? completedWorkouts,
    List<String>? attendanceDates,
    Map<String, dynamic>? progress,
    DateTime? joinDate,
    String? profileImage,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      membershipType: membershipType ?? this.membershipType,
      trainerId: trainerId ?? this.trainerId,
      hasActiveCourse: hasActiveCourse ?? this.hasActiveCourse,
      currentCourse: currentCourse ?? this.currentCourse,
      completedWorkouts: completedWorkouts ?? this.completedWorkouts,
      attendanceDates: attendanceDates ?? this.attendanceDates,
      progress: progress ?? this.progress,
      joinDate: joinDate ?? this.joinDate,
      profileImage: profileImage ?? this.profileImage,
    );
  }
}
