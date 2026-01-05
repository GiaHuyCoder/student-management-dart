import '../entities/student.dart';

abstract class StudentRepository {
  void addStudent(Student student);

  List<Student> getAllStudents();

  Student? findById(String id);

  List<Student> searchByNameOrEmail(String keyword);

  List<Student> getExpelledStudents();

  void updateStudent(Student student);

  void deleteStudent(String id);
}
