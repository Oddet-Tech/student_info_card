import 'package:flutter/foundation.dart';
import '../models/student_models.dart';
class StudentViewModel extends ChangeNotifier {

  StudentModels _student = StudentModels(
    name: "Mpho",
    favoriteSubject: "TPG316C",
    subjects: ["TPG316C", "TPG317C", "TPG318C", "TPG319C"],
    currentIndex: 0,
  );
  String get name => _student.name;
  String get favoriteSubject => _student.favoriteSubject;
  List<String> get subjects => _student.subjects;
  int get currentIndex => _student.currentIndex;

  String get currentSubject => _student.subjects[_student.currentIndex];

  void ChangeSubject() {
    int newIndex = (_student.currentIndex + 1) % _student.subjects.length;
    
      _student=_student.copyWith(
        currentIndex: newIndex,
      );
      notifyListeners();
    
  }
}
 