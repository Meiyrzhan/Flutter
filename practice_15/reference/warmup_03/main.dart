import 'package:material_ui/material_ui.dart';
import 'validation.dart';

void main() => runApp(const MaterialApp(home: DetailsForm()));

class DetailsForm extends StatefulWidget {
  const DetailsForm({super.key});

  @override
  State<DetailsForm> createState() => _DetailsFormState();
}

class _DetailsFormState extends State<DetailsForm> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(key: formKey, child: Column(children: [
          TextFormField(controller: name, decoration: const InputDecoration(labelText: 'Name'), validator: validateName),
          TextFormField(controller: email, decoration: const InputDecoration(labelText: 'Email'), validator: validateEmail),
          ElevatedButton(onPressed: () {
            if (formKey.currentState!.validate()) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved')));
            }
          }, child: const Text('Save')),
        ])),
      ),
    );
  }
}
