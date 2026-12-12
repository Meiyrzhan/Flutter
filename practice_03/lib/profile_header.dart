import 'package:material_ui/material_ui.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String university;

  const ProfileHeader({
    super.key,
    required this.name,
    required this.university,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/images/profile.png', width: 120, height: 120),
        const SizedBox(height: 16),
        Text(
          name,
          style: TextStyle(
            fontFamily: 'StudentPixel',
            fontSize: 28,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 8),
        Text(university, textAlign: TextAlign.center),
      ],
    );
  }
}
