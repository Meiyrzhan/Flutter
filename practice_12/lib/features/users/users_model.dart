import 'package:flutter/foundation.dart';

import '../../core/api/api_exception.dart';
import 'user.dart';
import 'user_repository.dart';

class UsersModel extends ChangeNotifier {
  UsersModel(this._repo);

  final UserRepository _repo;
  List<User> items = const [];
  ApiException? error;
  bool loading = false;
  bool fromCache = false;
  bool _disposed = false;

  Future<void> load() async {
    if (loading) return;
    loading = true;
    error = null;
    notifyListeners();
    try {
      final result = await _repo.getAll();
      items = result.items;
      fromCache = result.fromCache;
    } on ApiException catch (caught) {
      error = caught;
      fromCache = false;
    } finally {
      loading = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<User> createUser(User draft) async {
    final created = await _repo.create(draft);
    items = [created, ...items];
    if (!_disposed) notifyListeners();
    return created;
  }

  @override
  void dispose() {
    _disposed = true;
    _repo.close();
    super.dispose();
  }
}
