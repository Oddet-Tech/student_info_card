import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/student_viewmodels.dart';

class StudentView extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<StudentViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Info Card-MVVM"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStudentInfoCard(viewModel),
            const SizedBox(height: 20),
            _buildSubjectIndicator(),
            const SizedBox(height: 20),
            _buildChangeButton(),
            const SizedBox(height: 20),
            _buildButtonList(),
            
          ],
        ),
      ),
    );
  }
}
Widget _buildStudentInfoCard(StudentViewModel viewModel) {
  return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.green, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Student Name: ${viewModel.name}",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            "Favorite Subject: ${viewModel.currentSubject}",
            style: TextStyle(fontSize: 18, color: Colors.grey[700]),
          )
        ]
      ),
  );
}
Widget _buildSubjectIndicator() {
  return  Consumer<StudentViewModel>(
    builder: (context, viewModel, child) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          "Current Subject: ${viewModel.currentSubject}",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    },
  );
}
Widget _buildChangeButton() {
  return Builder(
    builder: (context) {
      return SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(left: 150, right: 150),
          child: ElevatedButton(
            onPressed: () {context.read<StudentViewModel>().ChangeSubject();},
            child: const Text("Change Subject",),
          ),
        ),
      );
    },
  );
}
Widget _buildButtonList() {
return Consumer<StudentViewModel>(
  builder: (context, viewModel, child) {
    return Column(
     children: [
      const Text("Available Subjects:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: viewModel.subjects.map((subject) {
          final isCurrent = subject == viewModel.currentSubject;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isCurrent ? Colors.blue : Colors.grey[300],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              subject,
              style: TextStyle(
                color: isCurrent ? Colors.white : Colors.black,
                fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        }).toList(),
      ),

     ],
      );
    
  },
);
}