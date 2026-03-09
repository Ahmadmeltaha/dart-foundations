// student grade manager - OOP with Student and Classroom classes

class Student {
  String name;
  List<double> grades = [];

  Student(this.name);
  void addGrade(double grade) {
    grades.add(grade);
  }

  double getAverage() {
    if (grades.isEmpty) return 0;
    double sum = grades.reduce((a, b) => a + b);
    return sum / grades.length;
  }

  // converts numeric average to letter grade
  String getLetterGrade() {
    double avg = getAverage();
    if (avg >= 90)
      return "A";
    else if (avg >= 80)
      return "B";
    else if (avg >= 70)
      return "C";
    else if (avg >= 60)
      return "D";
    else
      return "F";
  }

  bool isPassing() => getAverage() >= 60;
}

class Classroom {
  List<Student> students = [];
  void addStudent(Student student) {
    students.add(student);
  }

  // sorts students by average descending, top one is first
  Student? getTopStudent() {
    if (students.isEmpty) return null;
    students.sort((a, b) => b.getAverage().compareTo(a.getAverage()));
    return students.first;
  }

  // fold adds up all averages then divides by number of students
  double getClassAverage() {
    if (students.isEmpty) return 0;
    double total = students.fold(
      0,
      (sum, student) => sum + student.getAverage(),
    );
    return total / students.length;
  }

  // filters out students who aren't passing
  List<Student> getFailingStudents() {
    return students.where((student) => !student.isPassing()).toList();
  }
}

void main() {
  Student s1 = Student("Ahmad");
  s1.addGrade(85);
  s1.addGrade(90);

  Student s2 = Student("Malek");
  s2.addGrade(55);
  s2.addGrade(60);

  Student s3 = Student("Hamza");
  s3.addGrade(70);
  s3.addGrade(75);

  Classroom class1 = Classroom();
  class1.addStudent(s1);
  class1.addStudent(s2);
  class1.addStudent(s3);

  for (Student s in class1.students) {
    print("--- ${s.name} ---");
    print("Average: ${s.getAverage()}");
    print("Grade: ${s.getLetterGrade()}");
    print("Passing: ${s.isPassing()}");
    print("");
  }

  print("=== Classroom Summary ===");
  // ?. in case there are no students
  print("Top Student: ${class1.getTopStudent()?.name}");
  print("Class Average: ${class1.getClassAverage()}");
  print(
    "Failing Students: ${class1.getFailingStudents().map((s) => s.name).join(", ")}",
  );
}
