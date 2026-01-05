import '../../domain/entities/student.dart';
import '../../domain/repositories/student_repository.dart';

class StudentRepositoryImpl implements StudentRepository {
  final List<Student> _students = [];

  @override
  void addStudent(Student student) {
    // Validate tuổi
    if (student.age <= 18) {
      throw Exception("Tuổi phải lớn hơn 18");
    }

    // Validate email không trùng
    bool emailExists = _students.any(
      (s) => s.email.toLowerCase() == student.email.toLowerCase(),
    );

    if (emailExists) {
      throw Exception("Email đã tồn tại");
    }

    _students.add(student);
  }

  @override
  List<Student> getAllStudents() {
    return _students;
  }

  @override
  Student? findById(String id) {
    try {
      return _students.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  List<Student> searchByNameOrEmail(String keyword) {
    return _students
        .where(
          (s) =>
              s.name.toLowerCase().contains(keyword.toLowerCase()) ||
              s.email.toLowerCase().contains(keyword.toLowerCase()),
        )
        .toList();
  }

  @override
  List<Student> getExpelledStudents() {
    return _students.where((s) => s.expelled).toList();
  }

  @override
  void updateStudent(Student student) {
    int index = _students.indexWhere((s) => s.id == student.id);
    if (index != -1) {
      _students[index] = student;
    }
  }

  @override
  void deleteStudent(String id) {
    _students.removeWhere((s) => s.id == id);
  }
}
