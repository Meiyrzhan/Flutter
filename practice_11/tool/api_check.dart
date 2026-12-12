import 'dart:io';

import 'package:practice_11/core/api/api_exception.dart';
import 'package:practice_11/features/users/user.dart';
import 'package:practice_11/features/users/user_repository.dart';

Future<void> main() async {
  final repository = UserRepository.live();
  try {
    final users = await repository.getAll();
    for (final user in users) {
      stdout.writeln(user.name);
    }
    stdout.writeln('Total: ${users.length}');

    final filtered = await repository.getAll(id: 3);
    stdout.writeln('Filtered result count: ${filtered.length}');

    try {
      await repository.getById(999);
    } on NotFoundException {
      stdout.writeln('not found');
    }

    final created = await repository.create(
      User.draft(
        name: 'Test User',
        username: 'tester',
        email: 'test@example.com',
      ),
    );
    stdout.writeln('POST created id: ${created.id}');
  } finally {
    repository.close();
  }
}
