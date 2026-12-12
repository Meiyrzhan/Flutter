import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'api/fake_api.dart';
import 'widgets/empty_view.dart';
import 'widgets/error_view.dart';
import 'widgets/loading_view.dart';
import 'widgets/student_list.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key, this.api});

  final FakeApi? api;

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  List<Student>? _students;
  Object? _error;
  late final FakeApi _api = widget.api ?? FakeApi();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    setState(() {
      _students = null;
      _error = null;
    });

    try {
      final list = await _api.fetchStudents();
      if (!mounted) return;
      setState(() => _students = list);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e);
    }
  }

  Future<void> _save() async {
    if (_saving || _students == null) return;
    setState(() => _saving = true);

    try {
      await _api.save(_students!.length);
      if (!mounted) return;
      setState(() => _saving = false);
      Navigator.pop(context);
    } on StateError catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (_error != null) {
      content = ErrorView(onRetry: () async {
        await _load();
      });
    } else if (_students == null) {
      content = const LoadingView();
    } else if (_students!.isEmpty) {
      content = const EmptyView();
    } else {
      content = StudentList(students: _students!);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Students · By hand'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _saving || _students == null
                ? null
                : () async {
                    await _load();
                  },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: content,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Save',
        onPressed: _saving || _students == null || _error != null
            ? null
            : () async {
                await _save();
              },
        child: _saving
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.save),
      ),
    );
  }
}
