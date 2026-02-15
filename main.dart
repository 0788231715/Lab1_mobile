// COMPLETE LAB 1 SOLUTION - All Questions in One File
// Smart Inventory Management System Demo

import 'dart:async';

// ==================== PART 1: FUNCTIONS ====================

// Q1: welcomeMessage Function
void welcomeMessage() {
  print('=== Welcome to the School System ===');
  print('===============================================\n');
}

// Q2: createStudent with Named Parameters
void createStudent({required String name, required int age}) {
  print('🎓 STUDENT REGISTRATION');
  print('Name: $name');
  print('Age: $age');
  print('Registration Complete!\n');
}

// Q3: createTeacher with Optional Parameter
void createTeacher(String name, [String? subject = 'Subject not assigned']) {
  print('👨‍🏫 TEACHER REGISTRATION');
  print('Name: $name');
  print('Subject: $subject\n');
}

// ==================== PART 2: CONSTRUCTORS AND CLASSES ====================

// Q4: Student Class with Constructor
class Student {
  String name;
  int age;

  // Constructor
  Student(this.name, this.age);

  @override
  String toString() => 'Student(name: $name, age: $age)';
}

// Q5: Creating and Using Student Object
void demoStudentObject() {
  // Create a student object
  Student student1 = Student('Alice Johnson', 17);

  // Print student details
  print('📋 STUDENT OBJECT CREATED');
  print('Object Type: ${student1.runtimeType}');
  print('Student Name: ${student1.name}');
  print('Student Age: ${student1.age}\n');
}

// ==================== PART 3: INHERITANCE ====================

// Q6: Person Class
class Person {
  String name;
  Person(this.name);

  void introduce() {
    print('👋 Introduction: Hello, my name is $name');
  }
}

// Q7: Student Inheriting from Person
class Student2 extends Person {
  int age;
  Student2(String name, this.age) : super(name);
}

void demoInheritance() {
  Student2 student = Student2('Bob Wilson', 16);
  student.introduce(); // Calls inherited method
  print('');
}

// ==================== PART 4: INTERFACES ====================

// Q8: Abstract Class Registrable (Interface)
abstract class Registrable {
  void registerCourse(String courseName);
}

// Q9: Student Implementing Registrable
class Student3 implements Registrable {
  String name;
  Student3(this.name);

  @override
  void registerCourse(String courseName) {
    print('✅ COURSE REGISTRATION');
    print('Student: $name');
    print('Course: $courseName');
    print('Status: Registered Successfully\n');
  }
}

void demoInterface() {
  Student3 student = Student3('Charlie Brown');
  student.registerCourse('Computer Science');
}

// ==================== PART 5: MIXINS ====================

// Q10: AttendanceMixin
mixin AttendanceMixin {
  int _attendanceCount = 0;

  void markAttendance() {
    _attendanceCount++;
    print('📝 Attendance Marked: Total = $_attendanceCount');
  }

  int get attendanceCount => _attendanceCount;
}

// Q11: Applying AttendanceMixin to Student
class Student4 with AttendanceMixin {
  String name;
  Student4(this.name);
}

void demoMixin() {
  Student4 student = Student4('David Miller');
  print('🎯 ATTENDANCE TRACKING');
  student.markAttendance();
  student.markAttendance();
  student.markAttendance();
  print('Final Attendance Count: ${student.attendanceCount}\n');
}

// ==================== PART 6: COLLECTIONS ====================

// Q12: List of Student Objects
void demoList() {
  List<Student> students = [
    Student('Emma Watson', 16),
    Student('Frank Ocean', 17),
    Student('Grace Kelly', 15),
  ];

  print('📚 STUDENT LIST');
  print('Total Students: ${students.length}');
  for (int i = 0; i < students.length; i++) {
    print('${i + 1}. ${students[i].name}');
  }
  print('');
}

// Q13: Map with Student ID as Key
void demoMap() {
  Map<String, Student> studentMap = {
    'S001': Student('Henry Ford', 18),
    'S002': Student('Ivy League', 19),
    'S003': Student('Jack Sparrow', 17),
  };

  print('🗺️ STUDENT MAP');
  print('Total Entries: ${studentMap.length}');
  studentMap.forEach((id, student) {
    print('ID: $id → Name: ${student.name}');
  });
  print('');
}

// ==================== PART 7: ANONYMOUS AND ARROW FUNCTIONS ====================

// Q14: Anonymous Function to Print Student Names
void demoAnonymousFunction() {
  List<Student> students = [
    Student('Karen Smith', 16),
    Student('Leo Tolstoy', 17),
    Student('Mona Lisa', 15),
  ];

  print('👥 STUDENT NAMES (Anonymous Function)');
  // Using anonymous function with forEach
  students.forEach((Student student) {
    print('• ${student.name}');
  });
  print('');
}

// Q15: Arrow Function for Greeting
String greetStudent(String name) => '🎉 Welcome, $name!';

void demoArrowFunction() {
  print('💬 GREETINGS (Arrow Function)');
  print(greetStudent('Nathan Drake'));
  print(greetStudent('Olivia Pope'));
  print('');
}

// ==================== PART 8: ASYNCHRONOUS PROGRAMMING ====================

// Q16: Async Function loadStudents()
Future<List<Student>> loadStudents() async {
  print('⏳ Loading students (simulating 2-second delay)...');
  // Simulate loading delay (e.g., API call, database query)
  await Future.delayed(Duration(seconds: 2));

  return [
    Student('Peter Parker', 16),
    Student('Quincy Adams', 17),
    Student('Rachel Green', 15),
  ];
}

// Q17: Using Await with loadStudents()
void demoAsyncAwait() async {
  print('🚀 STARTING ASYNC OPERATION');
  List<Student> loadedStudents = await loadStudents();
  print('✅ LOADING COMPLETE');
  print('Students Loaded: ${loadedStudents.length}');
  loadedStudents.forEach((s) => print('- ${s.name}'));
  print('');
}

// ==================== PART 9: INTEGRATION CHALLENGE ====================

// Q19: Base Registrable Class for proper inheritance
class BaseRegistrable implements Registrable {
  @override
  void registerCourse(String courseName) {
    print('📖 Base registration for course: $courseName');
  }
}

// Updated NotificationMixin - without 'on' constraint to avoid issues
mixin NotificationMixin {
  void registerCourseWithNotification(
    String courseName,
    void Function(String) originalRegisterCourse,
  ) {
    print('🔔 NOTIFICATION: Course registration starting...');
    originalRegisterCourse(courseName);
    print('🔔 NOTIFICATION: Registration completed successfully!');
    print('📧 Email notification sent to student\n');
  }
}

// Base Student class for Q19 (simpler approach)
class Student6 extends Person with AttendanceMixin {
  int age;
  List<String> _courses = [];

  Student6(String name, this.age) : super(name);

  void registerCourse(String courseName) {
    _courses.add(courseName);
    print('📖 Course Added: $courseName');
    print('Total Courses: ${_courses.length}');
  }

  void registerCourseWithNotification(String courseName) {
    print('🔔 NOTIFICATION: Course registration starting...');
    registerCourse(courseName);
    print('🔔 NOTIFICATION: Registration completed successfully!');
    print('📧 Email notification sent to student\n');
  }
}

void demoNotificationMixin() {
  Student6 student = Student6('Samuel Jackson', 18);
  print('🎯 COURSE REGISTRATION WITH NOTIFICATIONS');
  student.registerCourseWithNotification('Mathematics');
  student.registerCourseWithNotification('Physics');
}

// Alternative implementation that properly handles the mixin
mixin ProperNotificationMixin {
  void registerCourse(String courseName) {
    print('🔔 NOTIFICATION Wrapper');
  }
}

class Student7 extends Person
    with AttendanceMixin, ProperNotificationMixin
    implements Registrable {
  int age;
  List<String> _courses = [];

  Student7(String name, this.age) : super(name);

  @override
  void registerCourse(String courseName) {
    _courses.add(courseName);
    print('📖 Course Added: $courseName');
    print('Total Courses: ${_courses.length}');
    print('🔔 NOTIFICATION: Registration completed!\n');
  }
}

void demoAlternativeImplementation() {
  print('🎯 ALTERNATIVE IMPLEMENTATION');
  Student7 student = Student7('Samuel Jackson', 18);
  student.registerCourse('Mathematics');
  student.registerCourse('Physics');
}

// ==================== MAIN FUNCTION - DEMONSTRATES ALL QUESTIONS ====================

void main() async {
  print('=' * 50);
  print('COMPLETE LAB 1 SOLUTION - DEMONSTRATION');
  print('=' * 50);

  // PART 1: FUNCTIONS
  print('\n📌 PART 1: FUNCTIONS');
  print('-' * 30);
  welcomeMessage(); // Q1
  createStudent(name: 'John', age: 16); // Q2
  createTeacher('Mr. Smith'); // Q3 (without subject)
  createTeacher('Ms. Johnson', 'Mathematics'); // Q3 (with subject)

  // PART 2: CONSTRUCTORS AND CLASSES
  print('\n📌 PART 2: CONSTRUCTORS AND CLASSES');
  print('-' * 30);
  demoStudentObject(); // Q4 & Q5

  // PART 3: INHERITANCE
  print('\n📌 PART 3: INHERITANCE');
  print('-' * 30);
  demoInheritance(); // Q6 & Q7

  // PART 4: INTERFACES
  print('\n📌 PART 4: INTERFACES');
  print('-' * 30);
  demoInterface(); // Q8 & Q9

  // PART 5: MIXINS
  print('\n📌 PART 5: MIXINS');
  print('-' * 30);
  demoMixin(); // Q10 & Q11

  // PART 6: COLLECTIONS
  print('\n📌 PART 6: COLLECTIONS');
  print('-' * 30);
  demoList(); // Q12
  demoMap(); // Q13

  // PART 7: ANONYMOUS AND ARROW FUNCTIONS
  print('\n📌 PART 7: ANONYMOUS AND ARROW FUNCTIONS');
  print('-' * 30);
  demoAnonymousFunction(); // Q14
  demoArrowFunction(); // Q15

  // PART 8: ASYNCHRONOUS PROGRAMMING
  print('\n📌 PART 8: ASYNCHRONOUS PROGRAMMING');
  print('-' * 30);
  demoAsyncAwait(); // Q16 & Q17

  // PART 9: INTEGRATION CHALLENGE
  print('\n📌 PART 9: INTEGRATION CHALLENGE');
  print('-' * 30);
  print('\n--- Option 1: Using Student6 with explicit notification method ---');
  demoNotificationMixin(); // Q19 simplified

  print('\n--- Option 2: Alternative implementation with proper mixin ---');
  demoAlternativeImplementation();

  // Q18 and Q20 are handwritten answers - displayed as comments
  print('\n📌 Q18: Mixins vs Inheritance (HANDWRITTEN ANSWER)');
  print('''
  Why Mixins Are Useful:
  1. Code Reuse Without Inheritance
  2. Avoid Diamond Problem
  3. Modular Design
  4. Flexible Composition
  5. Single Responsibility
  
  Difference Between Inheritance and Mixins:
  INHERITANCE (extends):
  - Establishes "is-a" relationship
  - Creates parent-child hierarchy
  - Can only extend one class
  - Tight coupling between classes
  
  MIXINS (with):
  - Establishes "has-a" capability
  - No hierarchical relationship
  - Can apply multiple mixins
  - Loose coupling
  ''');

  print('\n📌 Q20: Dart and Flutter Relationship (HANDWRITTEN ANSWER)');
  print('''
  How Learning Dart Helps Understand Flutter:
  1. LANGUAGE FOUNDATION: Flutter is built with Dart
  2. WIDGET SYSTEM: Uses Dart classes extensively
  3. ASYNCHRONOUS PROGRAMMING: async/await for API calls
  4. HOT RELOAD: Enabled by Dart's JIT compilation
  5. STATE MANAGEMENT: Built on Dart's variables and objects
  6. NULL SAFETY: Prevents runtime errors
  7. PACKAGE MANAGEMENT: Dart's pub package manager
  8. CROSS-PLATFORM: Dart's compilation capabilities
  ''');

  print('\n' + '=' * 50);
  print('✅ DEMONSTRATION COMPLETE');
  print('=' * 50);
}
