import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FA),
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 42,
                    backgroundColor: Color(0xffDDF5E7),
                    child: Icon(Icons.person, size: 45, color: Colors.green),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Your Name',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    'yourname@gmail.com',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),

                  const SizedBox(height: 15),

                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Edit Profile'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Account Section
            buildSectionTitle('Account'),

            buildProfileTile(
              icon: Icons.person_outline,
              title: 'Personal Information',
              onTap: () {},
            ),

            buildProfileTile(
              icon: Icons.lock_outline,
              title: 'Change Password',
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // Preferences Section
            buildSectionTitle('Preferences'),

            buildProfileTile(
              icon: Icons.dark_mode_outlined,
              title: 'Dark Mode',
              onTap: () {},
            ),

            buildProfileTile(
              icon: Icons.currency_exchange,
              title: 'Currency',
              subtitle: 'Indian Rupee (₹)',
              onTap: () {},
            ),

            buildProfileTile(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // Data Management
            buildSectionTitle('Data Management'),

            buildProfileTile(
              icon: Icons.download_outlined,
              title: 'Export Transactions',
              onTap: () {},
            ),

            buildProfileTile(
              icon: Icons.backup_outlined,
              title: 'Backup Data',
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // Support
            buildSectionTitle('Support'),

            buildProfileTile(
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () {},
            ),

            buildProfileTile(
              icon: Icons.info_outline,
              title: 'About App',
              onTap: () {},
            ),

            const SizedBox(height: 20),

            // Logout Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text(
                  'Logout',
                  style: TextStyle(color: Colors.red),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 5),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget buildProfileTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
