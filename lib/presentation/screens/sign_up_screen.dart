import 'package:flutter/widgets.dart';

import '../widgets/auth_form.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) => const AuthForm(signUp: true);
}
