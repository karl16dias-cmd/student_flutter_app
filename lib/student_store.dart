class StudentStore {
  static List<Map<String, String>> students = [];

  static void addStudent(String name, String age, String roll) {
    students.add({'name': name, 'age': age, 'roll': roll});
  }
}
