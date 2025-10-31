import 'package:flutter/material.dart';
import '../config/app_routes.dart';
import '../data/student_data.dart';
import '../models/student.dart';
import '../widgets/student_list_item.dart';

/// Màn hình danh sách sinh viên
class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  late List<Student> students;

  @override
  void initState() {
    super.initState();
    students = StudentData.getSampleStudents();
  }

  void _navigateToDetail(Student student) async {
    final updatedStudent = await Navigator.pushNamed(
      context,
      AppRoutes.studentDetail,
      arguments: student,
    );

    if (updatedStudent != null && updatedStudent is Student) {
      _updateStudent(updatedStudent);
    }
  }

  void _updateStudent(Student updatedStudent) {
    setState(() {
      final index = students.indexWhere((s) => s.id == updatedStudent.id);
      if (index != -1) {
        students[index] = updatedStudent;
      }
    });

    _showSuccessMessage(updatedStudent.name);
  }

  void _showSuccessMessage(String studentName) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text('Đã cập nhật: $studentName')),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sinh viên'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: students.isEmpty ? _buildEmptyState() : _buildStudentList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_outlined, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            'Chưa có sinh viên nào',
            style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: students.length,
      itemBuilder: (context, index) {
        return StudentListItem(
          student: students[index],
          onTap: () => {
            // _navigateToDetail(students[index])
          },
        );
      },
    );
  }
}
