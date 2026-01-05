import 'dart:io';

import '../data/repositories/student_repository_impl.dart';
import '../domain/entities/student.dart';

final StudentRepositoryImpl studentRepo = StudentRepositoryImpl();

void startApp() {
  while (true) {
    print("\n===== QUẢN LÝ SINH VIÊN =====");
    print("1. Thêm sinh viên");
    print("2. Hiển thị danh sách sinh viên");
    print("3. Tìm sinh viên theo tên hoặc email");
    print("4. Xem sinh viên bị đuổi học");
    print("5. Đánh dấu sinh viên bị đuổi học");
    print("6. Xóa sinh viên");
    print("0. Thoát");
    stdout.write("Chọn chức năng: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addStudent();
        break;
      case '2':
        showAllStudents();
        break;
      case '3':
        searchStudent();
        break;
      case '4':
        showExpelledStudents();
        break;
      case '5':
        expelStudent();
        break;
      case '6':
        deleteStudent();
        break;
      case '0':
        print("Thoát chương trình.");
        return;
      default:
        print("Lựa chọn không hợp lệ");
    }
  }
}

void addStudent() {
  try {
    stdout.write("Mã SV: ");
    String id = stdin.readLineSync()!;

    stdout.write("Tên: ");
    String name = stdin.readLineSync()!;

    stdout.write("Email: ");
    String email = stdin.readLineSync()!;

    stdout.write("Tuổi: ");
    int age = int.parse(stdin.readLineSync()!);

    stdout.write("Môn yêu thích (phân cách bằng dấu phẩy): ");
    List<String> subjects = stdin
        .readLineSync()!
        .split(',')
        .map((e) => e.trim())
        .toList();

    studentRepo.addStudent(
      Student(
        id: id,
        name: name,
        email: email,
        age: age,
        favoriteSubjects: subjects,
      ),
    );

    print("✔ Thêm sinh viên thành công");
  } catch (e) {
    print(" ${e.toString()}");
  }
}

void showAllStudents() {
  List<Student> students = studentRepo.getAllStudents();

  if (students.isEmpty) {
    print("Danh sách sinh viên trống");
    return;
  }

  print("\n--- DANH SÁCH SINH VIÊN ---");
  for (var s in students) {
    printStudent(s);
  }
}

void searchStudent() {
  stdout.write("Nhập tên hoặc email cần tìm: ");
  String keyword = stdin.readLineSync()!;

  List<Student> results = studentRepo.searchByNameOrEmail(keyword);

  if (results.isEmpty) {
    print("Không tìm thấy sinh viên");
    return;
  }

  print("\n--- KẾT QUẢ TÌM KIẾM ---");
  for (var s in results) {
    printStudent(s);
  }
}

void showExpelledStudents() {
  List<Student> expelled = studentRepo.getExpelledStudents();

  if (expelled.isEmpty) {
    print("Không có sinh viên bị đuổi học");
    return;
  }

  print("\n--- SINH VIÊN BỊ ĐUỔI HỌC ---");
  for (var s in expelled) {
    printStudent(s);
  }
}

void expelStudent() {
  stdout.write("Nhập mã sinh viên cần đuổi học: ");
  String id = stdin.readLineSync()!;

  Student? student = studentRepo.findById(id);

  if (student == null) {
    print("Không tìm thấy sinh viên");
    return;
  }

  student.expelled = true;
  studentRepo.updateStudent(student);

  print("⚠ Sinh viên đã bị đuổi học");
}

void deleteStudent() {
  stdout.write("Nhập mã sinh viên cần xóa: ");
  String id = stdin.readLineSync()!;

  studentRepo.deleteStudent(id);
  print("🗑 Đã xóa sinh viên (nếu tồn tại)");
}

void printStudent(Student s) {
  print("----------------------------");
  print("Mã SV: ${s.id}");
  print("Tên: ${s.name}");
  print("Email: ${s.email}");
  print("Tuổi: ${s.age}");
  print("Trạng thái: ${s.expelled ? "Bị đuổi học" : "Đang học"}");
  print("Môn yêu thích: ${s.favoriteSubjects.join(', ')}");
}
