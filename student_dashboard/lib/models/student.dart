/// Data model representing a student profile.
class Student {
  final String name;
  final String nrp;
  final String studyProgram;
  final String className;
  final String semester;
  final String email;
  final String avatarAssetPath;

  const Student({
    required this.name,
    required this.nrp,
    required this.studyProgram,
    required this.className,
    required this.semester,
    required this.email,
    required this.avatarAssetPath,
  });

  String get programAndClass => '$studyProgram - $className';
}

const Student defaultStudent = Student(
  name: 'Dheva Alvian Alfarizzy Excellent',
  nrp: '5053251005',
  studyProgram: 'Rekayasa Perangkat Lunak',
  className: 'M',
  semester: 'Semester 3',
  email: 'dhevaalvian@student.ac.id',
  avatarAssetPath: 'assets/images/profile.png',
);
