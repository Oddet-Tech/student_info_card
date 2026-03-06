class StudentModels {

 final String name;
 final String favoriteSubject;
 final List<String> subjects;
 final int currentIndex;

StudentModels({required this.name,
 required this.favoriteSubject, 
 required this.subjects, 
 required this.currentIndex});

 StudentModels copyWith({
  String? name,
  String? favoriteSubject,
  List<String>? subjects,
  int? currentIndex,
 }) {
  return StudentModels(
    name: name ?? this.name,
    favoriteSubject: favoriteSubject ?? this.favoriteSubject,
    subjects: subjects ?? this.subjects,
    currentIndex: currentIndex ?? this.currentIndex,
  );
 }
}
