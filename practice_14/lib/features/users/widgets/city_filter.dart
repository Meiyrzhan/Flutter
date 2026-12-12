import 'package:material_ui/material_ui.dart';

class CityFilter extends StatelessWidget {
  const CityFilter({super.key, required this.city});
  final String city;
  @override
  Widget build(BuildContext context) =>
      Padding(padding: const EdgeInsets.all(8), child: Text('City: $city'));
}
