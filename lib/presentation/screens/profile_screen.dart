import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../data/demo_session.dart';
import '../../app/theme.dart';
import '../widgets/common_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
                  onTap: () => goToTab(context, 1),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  title: const Text('Edit profile'),
                  onTap: () => context.pushNamed(AppRoute.editProfile.name),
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
            onPressed: () => context.goNamed(AppRoute.welcome.name),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Log out'),
          ),
        ],
      ),
      bottomNavigationBar: const CampusNav(3),
    );
  }
}
