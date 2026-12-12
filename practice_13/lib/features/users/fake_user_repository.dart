import '../../core/api/api_exception.dart';
import 'user.dart';
import 'user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  final bool fail;
  final Duration delay;
  final List<User> _users = [
    User.draft(
      name: 'Leanne Graham',
      username: 'Bret',
      email: 'leanne@example.com',
    ),
    User.draft(
      name: 'Ervin Howell',
      username: 'Antonette',
      email: 'ervin@example.com',
    ),
  ];

  Future<void> _wait() async {
    if (delay != Duration.zero) await Future<void>.delayed(delay);
    if (fail) throw const NoConnectionException();
  }

  User _withId(User user, int id) =>
      User.fromJson({...user.toJson(), 'id': id});

  @override
  Future<UsersResult> getAll({int? id}) async {
    await _wait();
    final items = [
      for (var i = 0; i < _users.length; i++) _withId(_users[i], i + 1),
    ];
    return (
      items: items.where((u) => id == null || u.id == id).toList(),
      fromCache: false,
    );
  }

  @override
  Future<User> getById(int id) async {
    final result = await getAll(id: id);
    if (result.items.isEmpty) throw const NotFoundException();
    return result.items.single;
  }

  @override
  Future<User> create(User draft) async {
    await _wait();
    _users.add(draft);
    return _withId(draft, _users.length);
  }

  @override
  void close() {}
}
