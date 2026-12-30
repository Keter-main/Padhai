/// Represents the local student profile configuration.
class UserProfile {
  final String name;
  final String semester;
  final String college;
  final String targetExam;

  const UserProfile({
    this.name = 'User',
    this.semester = 'Semester 8',
    this.college = 'Law School',
    this.targetExam = 'University Semester Exams',
  });

  UserProfile copyWith({
    String? name,
    String? semester,
    String? college,
    String? targetExam,
  }) {
    return UserProfile(
      name: name ?? this.name,
      semester: semester ?? this.semester,
      college: college ?? this.college,
      targetExam: targetExam ?? this.targetExam,
    );
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      name: (map['name'] as String?)?.isNotEmpty == true
          ? map['name'] as String
          : 'User',
      semester: (map['semester'] as String?)?.isNotEmpty == true
          ? map['semester'] as String
          : 'Semester 8',
      college: (map['college'] as String?)?.isNotEmpty == true
          ? map['college'] as String
          : 'Law School',
      targetExam: (map['target_exam'] as String?)?.isNotEmpty == true
          ? map['target_exam'] as String
          : 'University Semester Exams',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': 1,
      'name': name,
      'semester': semester,
      'college': college,
      'target_exam': targetExam,
    };
  }
}
