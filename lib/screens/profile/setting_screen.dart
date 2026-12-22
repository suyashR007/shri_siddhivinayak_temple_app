import 'package:material_ui/material_ui.dart';
import 'package:babstrap_settings_screen/babstrap_settings_screen.dart';
import 'package:get/get.dart';
import 'package:shri_siddhivinayak_temple_app/constants/my_colors.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // User profile header
            // const UserProfileTile(
            //   userName: "User Name",
            //   userProfilePicture: NetworkImage("https://i.pravatar.cc/150"),
            // ),
            const SizedBox(height: 20),

            // App Settings Group
            SettingsGroup(
              settingsGroupTitle: 'App Settings',
              backgroundColor: Colors.white,
              items: [
                SettingsItem(
                  onTap: () => Get.toNamed(AppRoutes.logIn),
                  icons: Icons.login,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.blue,
                  ),
                  title: 'Log In',
                ),
                SettingsItem(
                  onTap: () => Get.toNamed(AppRoutes.noticeOverview),
                  icons: Icons.notifications,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.blue,
                  ),
                  title: 'Notification',
                ),
                SettingsItem(
                  onTap: () => Get.toNamed(AppRoutes.profileOverview),
                  icons: Icons.person,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.green,
                  ),
                  title: 'View Profile',
                ),
                SettingsItem(
                  onTap: () => Get.toNamed(AppRoutes.aartiBook),
                  icons: Icons.book,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: MyColors.primary,
                  ),
                  title: 'Aarti Book',
                ),
                SettingsItem(
                  onTap: () => Get.toNamed(AppRoutes.noticeOverview),
                  icons: Icons.announcement,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.orange,
                  ),
                  title: 'Notice Corner',
                ),
                SettingsItem(
                  onTap: () => Get.toNamed(AppRoutes.myAartiDates),
                  icons: Icons.calendar_today,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.purple,
                  ),
                  title: 'My Aarti Dates',
                ),
              ],
            ),
            const SizedBox(height: 20),

            // General Settings Group
            SettingsGroup(
              settingsGroupTitle: 'App',
              backgroundColor: Colors.white,
              items: [
                SettingsItem(
                  onTap: () {
                    // Navigate to Privacy Policy
                  },
                  icons: Icons.privacy_tip,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.red,
                  ),
                  title: 'Privacy Policy',
                ),
                SettingsItem(
                  onTap: () {
                    // Navigate to Terms and Conditions
                  },
                  icons: Icons.description,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.blueGrey,
                  ),
                  title: 'Terms and Conditions',
                ),
                SettingsItem(
                  onTap: () {
                    // Navigate to About App
                  },
                  icons: Icons.info,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.teal,
                  ),
                  title: 'About App',
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Account Settings Group
            SettingsGroup(
              settingsGroupTitle: 'Account Settings',
              backgroundColor: Colors.white,
              items: [
                SettingsItem(
                  onTap: () {
                    // Show delete account confirmation
                    Get.dialog(
                      AlertDialog(
                        title: const Text('Delete Account'),
                        content: const Text(
                          'Are you sure you want to delete your account? This action cannot be undone.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Get.back(),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              // Implement delete account logic
                              Get.back();
                            },
                            child: const Text(
                              'Delete',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  icons: Icons.delete_forever,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.red,
                  ),
                  title: 'Delete Account',
                ),
                SettingsItem(
                  onTap: () {
                    // Show logout confirmation
                    Get.dialog(
                      AlertDialog(
                        title: const Text('Log Out'),
                        content: const Text(
                          'Are you sure you want to log out?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Get.back(),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              // Implement logout logic
                              Get.back();
                            },
                            child: const Text('Log Out'),
                          ),
                        ],
                      ),
                    );
                  },
                  icons: Icons.logout,
                  iconStyle: IconStyle(
                    iconsColor: Colors.white,
                    withBackground: true,
                    backgroundColor: Colors.orange,
                  ),
                  title: 'Log Out',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
