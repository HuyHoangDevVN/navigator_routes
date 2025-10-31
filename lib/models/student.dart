/// Model đại diện cho một sinh viên
class Student {
  final int id;
  final String name;
  final String studentId;
  final String className;
  final double gpa;
  final DateTime birthDate;
  final String email;
  final String phone;

  Student({
    required this.id,
    required this.name,
    required this.studentId,
    required this.className,
    required this.gpa,
    required this.birthDate,
    required this.email,
    required this.phone,
  });

  /// Tạo bản sao với các thuộc tính có thể thay đổi
  Student copyWith({
    int? id,
    String? name,
    String? studentId,
    String? className,
    double? gpa,
    DateTime? birthDate,
    String? email,
    String? phone,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      studentId: studentId ?? this.studentId,
      className: className ?? this.className,
      gpa: gpa ?? this.gpa,
      birthDate: birthDate ?? this.birthDate,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

  /// Lấy tuổi từ ngày sinh
  int get age {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  /// Lấy xếp loại học lực dựa trên GPA
  String get academicRank {
    if (gpa >= 3.6) return 'Xuất sắc';
    if (gpa >= 3.2) return 'Giỏi';
    if (gpa >= 2.5) return 'Khá';
    if (gpa >= 2.0) return 'Trung bình';
    return 'Yếu';
  }

  /// Format ngày sinh
  String get formattedBirthDate {
    return '${birthDate.day.toString().padLeft(2, '0')}/${birthDate.month.toString().padLeft(2, '0')}/${birthDate.year}';
  }

  @override
  String toString() => 'Student(id: $id, name: $name, studentId: $studentId)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Student && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
