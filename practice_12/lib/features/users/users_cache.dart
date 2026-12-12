import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'user.dart';

class UsersCache {
  const UsersCache({this.directory});
  final Directory? directory;

  Future<File> _file() async {
    final dir = directory ?? await getApplicationDocumentsDirectory();
    final folder = Directory('${dir.path}/practice_12');
    await folder.create(recursive: true);
    return File('${folder.path}/users.json');
  }

  Future<void> save(List<User> users) async {
    final file = await _file();
    final temp = File('${file.path}.tmp');
    await temp.writeAsString(
      jsonEncode([for (final u in users) u.toJson()]),
      flush: true,
    );
    await temp.rename(file.path);
  }

  Future<List<User>?> load() async {
    final file = await _file();
    if (!await file.exists()) return null;
    final data = jsonDecode(await file.readAsString()) as List<dynamic>;
    return [for (final row in data) User.fromJson(row as Map<String, dynamic>)];
  }
}
