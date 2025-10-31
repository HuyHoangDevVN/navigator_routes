import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/student.dart';

/// Màn hình chi tiết sinh viên
class StudentDetailScreen extends StatefulWidget {
  const StudentDetailScreen({super.key});

  @override
  State<StudentDetailScreen> createState() => _StudentDetailScreenState();
}

class _StudentDetailScreenState extends State<StudentDetailScreen> {
  late TextEditingController _nameController;
  late TextEditingController _studentIdController;
  late TextEditingController _classNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _gpaController;

  late Student _student;
  bool _isInitialized = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      _student = ModalRoute.of(context)!.settings.arguments as Student;
      _nameController = TextEditingController(text: _student.name);
      _studentIdController = TextEditingController(text: _student.studentId);
      _classNameController = TextEditingController(text: _student.className);
      _emailController = TextEditingController(text: _student.email);
      _phoneController = TextEditingController(text: _student.phone);
      _gpaController = TextEditingController(text: _student.gpa.toString());
      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _studentIdController.dispose();
    _classNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _gpaController.dispose();
    super.dispose();
  }

  void _saveStudent() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updatedStudent = _student.copyWith(
      name: _nameController.text.trim(),
      studentId: _studentIdController.text.trim(),
      className: _classNameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      gpa: double.tryParse(_gpaController.text.trim()) ?? _student.gpa,
    );

    // Navigator.pop(context, updatedStudent);
  }

  void _cancel() {
    // Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết sinh viên'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                _buildInfoSection(),
                const SizedBox(height: 32),
                _buildActionButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final initial = _student.name.isNotEmpty
        ? _student.name[0].toUpperCase()
        : '?';

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Hero(
              tag: 'student_${_student.id}',
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text(
                  initial,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _getRankColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, color: _getRankColor(), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    _student.academicRank,
                    style: TextStyle(
                      color: _getRankColor(),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.cake, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 6),
                Text(
                  '${_student.age} tuổi (${_student.formattedBirthDate})',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getRankColor() {
    if (_student.gpa >= 3.6) return Colors.green;
    if (_student.gpa >= 3.2) return Colors.blue;
    if (_student.gpa >= 2.5) return Colors.orange;
    return Colors.grey;
  }

  Widget _buildInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Thông tin sinh viên',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _nameController,
          label: 'Họ và tên',
          icon: Icons.person,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Vui lòng nhập họ tên';
            }
            if (value.trim().length < 2) {
              return 'Tên phải có ít nhất 2 ký tự';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _studentIdController,
          label: 'Mã sinh viên',
          icon: Icons.badge,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Vui lòng nhập mã sinh viên';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _classNameController,
          label: 'Lớp',
          icon: Icons.class_,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Vui lòng nhập lớp';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _gpaController,
          label: 'GPA',
          icon: Icons.grade,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
          ],
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Vui lòng nhập GPA';
            }
            final gpa = double.tryParse(value);
            if (gpa == null) {
              return 'GPA phải là số';
            }
            if (gpa < 0 || gpa > 4) {
              return 'GPA phải từ 0.0 đến 4.0';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _emailController,
          label: 'Email',
          icon: Icons.email,
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Vui lòng nhập email';
            }
            if (!value.contains('@')) {
              return 'Email không hợp lệ';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _phoneController,
          label: 'Số điện thoại',
          icon: Icons.phone,
          keyboardType: TextInputType.phone,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Vui lòng nhập số điện thoại';
            }
            if (value.trim().length < 10) {
              return 'Số điện thoại không hợp lệ';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: _saveStudent,
          icon: const Icon(Icons.save),
          label: const Text(
            'Lưu thay đổi',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            minimumSize: const Size(double.infinity, 56),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _cancel,
          icon: const Icon(Icons.cancel),
          label: const Text('Hủy', style: TextStyle(fontSize: 16)),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
          ),
        ),
      ],
    );
  }
}
