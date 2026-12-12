import 'package:material_ui/material_ui.dart';

import 'detail_screen.dart';
import 'edit_screen.dart';
import 'routes.dart';
import 'students.dart';
import 'students_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
    ),
    initialRoute: Routes.students,
    routes: {Routes.students: (_) => const StudentsScreen()},
    onGenerateRoute: (settings) {
      final student = settings.arguments;
      if (settings.name == Routes.student) {
        return MaterialPageRoute<void>(
          builder: (_) => DetailScreen(student: student as Student),
        );
      }
      if (settings.name == Routes.edit) {
        return MaterialPageRoute<String>(
          builder: (_) => EditScreen(student: student as Student),
        );
      }
      return null;
    },
  );
}
