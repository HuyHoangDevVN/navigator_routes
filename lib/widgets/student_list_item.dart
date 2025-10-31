import 'package:flutter/material.dart';
import '../models/student.dart';

/// Widget hiển thị một item trong danh sách sinh viên
class StudentListItem extends StatelessWidget {
  final Student student;
  final VoidCallback onTap;

  const StudentListItem({
    super.key,
    required this.student,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              _buildAvatar(context),
              const SizedBox(width: 16),
              _buildStudentInfo(context),
              const SizedBox(width: 12),
              _buildTrailingIcon(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context) {
    // Lấy chữ cái đầu của tên
    final initial = student.name.isNotEmpty
        ? student.name[0].toUpperCase()
        : '?';

    // Chọn màu dựa trên GPA
    Color avatarColor;
    if (student.gpa >= 3.6) {
      avatarColor = Colors.green.shade600;
    } else if (student.gpa >= 3.2) {
      avatarColor = Colors.blue.shade600;
    } else if (student.gpa >= 2.5) {
      avatarColor = Colors.orange.shade600;
    } else {
      avatarColor = Colors.grey.shade600;
    }

    return Hero(
      tag: 'student_${student.id}',
      child: CircleAvatar(
        radius: 30,
        backgroundColor: avatarColor,
        child: Text(
          initial,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
    );
  }

  Widget _buildStudentInfo(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            student.name,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            student.studentId,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Icon(Icons.class_, size: 14, color: Colors.grey.shade600),
              const SizedBox(width: 4),
              Text(
                student.className,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              const SizedBox(width: 12),
              Icon(Icons.star, size: 14, color: Colors.amber.shade700),
              const SizedBox(width: 4),
              Text(
                'GPA: ${student.gpa.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrailingIcon(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: _getRankColor().withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            student.academicRank,
            style: TextStyle(
              fontSize: 10,
              color: _getRankColor(),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Color _getRankColor() {
    if (student.gpa >= 3.6) return Colors.green;
    if (student.gpa >= 3.2) return Colors.blue;
    if (student.gpa >= 2.5) return Colors.orange;
    return Colors.grey;
  }
}
