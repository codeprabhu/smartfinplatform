import 'package:flutter/material.dart';
import 'package:smart_finance_app/widgets/auth/auth_button.dart';
import 'package:smart_finance_app/widgets/auth/auth_loader.dart';
import 'package:smart_finance_app/widgets/auth/custom_text_field.dart';
import 'package:smart_finance_app/widgets/auth/validation_message.dart';

class WidgetTestPage extends StatelessWidget {
  WidgetTestPage({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Test'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: controller,
              hintText: 'Email',
              prefixIcon: Icons.email,
            ),

            const SizedBox(height: 20),

            AuthButton(
              text: 'Login',
              onPressed: () {},
            ),

            const SizedBox(height: 20),

            AuthLoader(),

            const SizedBox(height: 20),

            ValidationMessage(
              message: 'Invalid Email',
            ),
          ],
        ),
      ),
    );
  }
}