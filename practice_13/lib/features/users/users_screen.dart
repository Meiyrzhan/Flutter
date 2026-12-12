import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_exception.dart';
import 'users_model.dart';
import '../settings/settings_model.dart';
import 'widgets/offline.dart';
import 'widgets/request_error.dart';
import 'widgets/server_error.dart';
import 'widgets/generic_error.dart';
import 'widgets/loading_view.dart';
import 'widgets/user_list.dart';
import 'widgets/users_header.dart';
import 'widgets/offline_banner.dart';
import 'widgets/city_filter.dart';
import 'widgets/new_user_button.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) => Consumer<UsersModel>(
    builder: (context, model, child) {
      final city = context.watch<SettingsModel>().city;
      final filtered = model.items
          .where((u) => city == null || u.address.city == city)
          .toList();
      final content = model.loading
          ? const LoadingView()
          : switch (model.error) {
              null => UserList(items: filtered, onRefresh: model.load),
              NoConnectionException() => Offline(onRetry: model.load),
              NotFoundException() ||
              UnauthorizedException() => RequestError(onRetry: model.load),
              ServerException(:final status) => ServerError(
                status: status,
                onRetry: model.load,
              ),
              BadResponseException() => const GenericError(),
            };

      return Scaffold(
        appBar: UsersHeader(
          loading: model.loading,
          onRefresh: model.load,
          items: model.items,
        ),
        body: Column(
          children: [
            if (model.fromCache)
              OfflineBanner(loading: model.loading, onRetry: model.load),
            if (city != null) CityFilter(city: city),
            Expanded(child: content),
          ],
        ),
        floatingActionButton: NewUserButton(model: model),
      );
    },
  );
}
