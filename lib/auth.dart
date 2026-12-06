import 'package:material_ui/material_ui.dart';

import 'demo.dart';
import 'design.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, required this.onEnter, this.signUp = false});
  final VoidCallback onEnter;
  final bool signUp;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _form = GlobalKey<FormState>();
  bool _hide = true;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _enter() {
    if (!_form.currentState!.validate()) return;
    SessionScope.of(context).updateProfile(_name.text, _email.text);
    widget.onEnter();
  }

  @override
  Widget build(BuildContext context) {
    final signUp = widget.signUp;
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: signUp ? AppBar(title: const Text('Sign up')) : null,
      body: SafeArea(
        bottom: false,
        child: Form(
          key: _form,
          child: PageBody(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
            children: [
              if (!signUp)
                ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: SizedBox(
                    height: 168,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const FoodPhoto('spread', height: 168, radius: 0),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xEB282E23),
                                Color(0x90282E23),
                                Color(0x17282E23),
                              ],
                              stops: [0, .56, 1],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const BrandMark(size: 51),
                              const Spacer(),
                              Text(
                                'Campus\nBites',
                                style: theme.headlineMedium?.copyWith(
                                  color: cream,
                                  fontSize: 30,
                                  height: .98,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                const Align(
                  alignment: Alignment.centerLeft,
                  child: BrandMark(size: 54),
                ),
              const SizedBox(height: 22),
              Text(
                signUp ? 'Create your account' : 'Welcome to Campus Bites',
                style: theme.headlineMedium,
              ),
              const SizedBox(height: 7),
              Text(
                signUp ? 'Use your university email to get started.' : 'Log in with your university email to order from campus cafés.',
              ),
              const SizedBox(height: 22),
              if (signUp) ...[
                const FieldLabel('Full name'),
                TextFormField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    hintText: 'Enter your name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) =>
                      value!.trim().isEmpty ? 'Enter your full name' : null,
                ),
                const SizedBox(height: 14),
              ],
              const FieldLabel('University email'),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  hintText: 'student@university.edu.pk',
                  prefixIcon: Icon(Icons.mail_outline_rounded),
                ),
                validator: (value) =>
                    RegExp(
                      r'^[^\s@]+@[^\s@]+\.edu\.pk$',
                      caseSensitive: false,
                    ).hasMatch(value!.trim())
                    ? null
                    : 'Enter a university email ending in .edu.pk',
              ),
              const SizedBox(height: 14),
              const FieldLabel('Password'),
              TextFormField(
                controller: _password,
                obscureText: _hide,
                textInputAction: signUp
                    ? TextInputAction.next
                    : TextInputAction.done,
                onFieldSubmitted: signUp ? null : (_) => _enter(),
                decoration: InputDecoration(
                  hintText: signUp
                      ? 'At least 6 characters'
                      : 'Enter your password',
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  suffixIcon: IconButton(
                    tooltip: _hide ? 'Show password' : 'Hide password',
                    onPressed: () => setState(() => _hide = !_hide),
                    icon: Icon(
                      _hide
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
                validator: (value) =>
                    value!.length < 6 ? 'Enter at least 6 characters' : null,
              ),
              if (signUp) ...[
                const SizedBox(height: 14),
                const FieldLabel('Confirm password'),
                TextFormField(
                  controller: _confirm,
                  obscureText: _hide,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _enter(),
                  decoration: const InputDecoration(
                    hintText: 'Type your password again',
                    prefixIcon: Icon(Icons.lock_outline_rounded),
                  ),
                  validator: (value) =>
                      value == _password.text ? null : 'Passwords must match',
                ),
                const SizedBox(height: 20),
              ] else
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Forgot password?'),
                        content: const Text(
                          'Password reset will be available when university sign-in is connected.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    ),
                    child: const Text('Forgot password?'),
                  ),
                ),
              FilledButton(
                onPressed: _enter,
                child: Text(signUp ? 'Create account' : 'Log in'),
              ),
              Center(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      signUp
                          ? 'Already have an account?'
                          : 'New to Campus Bites?',
                    ),
                    TextButton(
                      onPressed: signUp
                          ? () => Navigator.pop(context)
                          : () => openPage(
                              context,
                              AuthScreen(onEnter: widget.onEnter, signUp: true),
                            ),
                      child: Text(signUp ? 'Log in' : 'Sign up'),
                    ),
                  ],
                ),
              ),
              if (!signUp)
                OutlinedButton.icon(
                  onPressed: widget.onEnter,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 17),
                  label: const Text('Explore demo'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
