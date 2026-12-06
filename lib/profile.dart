import 'package:material_ui/material_ui.dart';

import 'demo.dart';
import 'design.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onLogout});
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final demo = SessionScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: PageBody(
        children: [
          Panel(
            color: sage,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: olive,
                  foregroundColor: cream,
                  child: Icon(Icons.person_outline_rounded, size: 31),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        demo.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(demo.email),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const FieldLabel('Account settings'),
          Panel(
            padding: const EdgeInsets.all(2),
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_outlined),
                  title: const Text('Order notifications'),
                  subtitle: const Text('Pickup and order updates'),
                  value: demo.notifications,
                  onChanged: demo.setNotifications,
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: const Icon(Icons.receipt_long_outlined),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  title: const Text('My orders'),
                  onTap: () => openTab(context, 1),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  title: const Text('Edit profile'),
                  onTap: () => openPage(context, const _EditProfileScreen()),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: const Icon(Icons.help_outline_rounded),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  title: const Text('Help & about'),
                  onTap: () => showAboutDialog(
                    context: context,
                    applicationName: 'Campus Bites',
                    applicationIcon: const BrandMark(),
                    children: const [
                      Text(
                        'A campus café pickup prototype for our mobile app development course.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: onLogout,
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Log out'),
          ),
        ],
      ),
      bottomNavigationBar: const CampusNav(3),
    );
  }
}

class _EditProfileScreen extends StatefulWidget {
  const _EditProfileScreen();

  @override
  State<_EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<_EditProfileScreen> {
  late final TextEditingController _name;
  late final TextEditingController _email;
  final _form = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final session = context
        .getInheritedWidgetOfExactType<SessionScope>()!
        .notifier!;
    _name = TextEditingController(text: session.name);
    _email = TextEditingController(text: session.email);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Edit profile')),
    body: Form(
      key: _form,
      child: PageBody(
        children: [
          const FieldLabel('Full name'),
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            validator: (value) =>
                value!.trim().isEmpty ? 'Enter your full name' : null,
          ),
          const SizedBox(height: 13),
          const FieldLabel('University email'),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            validator: (value) =>
                RegExp(
                  r'^[^\s@]+@[^\s@]+\.edu\.pk$',
                  caseSensitive: false,
                ).hasMatch(value!.trim())
                ? null
                : 'Enter a university email ending in .edu.pk',
          ),
          const SizedBox(height: 19),
          FilledButton(
            onPressed: () {
              if (!_form.currentState!.validate()) return;
              SessionScope.of(context).updateProfile(_name.text, _email.text);
              Navigator.pop(context);
            },
            child: const Text('Save changes'),
          ),
        ],
      ),
    ),
  );
}
