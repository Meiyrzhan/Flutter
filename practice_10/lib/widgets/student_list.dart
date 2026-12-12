import 'package:material_ui/material_ui.dart';

import '../api/fake_api.dart';

class StudentList extends StatelessWidget {
  const StudentList({super.key, required this.students, this.compact = false});

  final List<Student> students;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: students.length,
      itemBuilder: (context, index) {
        final student = students[index];
        return ListTile(
          dense: compact,
          leading: CircleAvatar(child: Text(student.name[0])),
          title: Text(student.name),
          subtitle: Text(student.group),
          trailing: Text(
            student.gpa?.toStringAsFixed(1) ?? '—',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        );
      },
    );
  }
}
