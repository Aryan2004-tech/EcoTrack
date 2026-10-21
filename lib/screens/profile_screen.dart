import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDarkMode;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = 'User';
  String userEmail = '';
  String userUsername = '';
  String userBio =
      'Passionate about a cleaner and greener tomorrow.';

  String selectedAvatar =
      'assets/avatars/avatar1.png';

  final List<String> avatars = [
    'assets/avatars/avatar1.png',
    'assets/avatars/avatar2.png',
    'assets/avatars/avatar3.png',
    'assets/avatars/avatar4.png',
    'assets/avatars/avatar5.png',
    'assets/avatars/avatar6.png',
  ];

  @override
  void initState() {
    super.initState();
    loadUserProfile();
  }

  Future<void> loadUserProfile() async {
    final name = await AuthService.getName();
    final email = await AuthService.getEmail();
    final username = await AuthService.getUsername();
    final bio = await AuthService.getBio();
    final avatar = await AuthService.getAvatar();

    if (!mounted) return;

    setState(() {
      userName = name ?? 'User';
      userEmail = email ?? '';
      userUsername = username ?? '';
      userBio = bio ??
          'Passionate about a cleaner and greener tomorrow.';
      selectedAvatar =
          avatar ?? 'assets/avatars/avatar1.png';
    });
  }

  Future<void> saveProfile() async {
    await AuthService.updateProfile(
      name: userName,
      username: userUsername,
      email: userEmail,
      bio: userBio,
      avatar: selectedAvatar,
    );
  }

  Future<void> editField({
    required String title,
    required String currentValue,
    required Function(String) onSave,
    int maxLines = 1,
  }) async {
    final controller =
    TextEditingController(text: currentValue);

    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit $title'),

          content: TextField(
            controller: controller,
            maxLines: maxLines,

            decoration: InputDecoration(
              labelText: title,
              border: const OutlineInputBorder(),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  controller.text.trim(),
                );
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (result != null && result.isNotEmpty) {
      setState(() {
        onSave(result);
      });

      await saveProfile();
    }
  }

  void showAvatarPicker() {
    final isDark = widget.isDarkMode;

    showModalBottomSheet(
      context: context,

      backgroundColor:
      isDark ? const Color(0xFF102B32) : Colors.white,

      isScrollControlled: true,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),

      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Container(
                width: 45,
                height: 5,

                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Change Profile Picture',

                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? Colors.white
                      : Colors.black,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Choose one of the available avatars',

                style: TextStyle(
                  color: isDark
                      ? Colors.white70
                      : Colors.black54,
                ),
              ),

              const SizedBox(height: 25),

              GridView.builder(
                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                itemCount: avatars.length,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),

                itemBuilder: (context, index) {
                  final avatar = avatars[index];

                  final isSelected =
                      selectedAvatar == avatar;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAvatar = avatar;
                      });

                      Navigator.pop(context);

                      saveProfile();
                    },

                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            border: Border.all(
                              color: isSelected
                                  ? Colors.greenAccent
                                  : Colors.transparent,
                              width: 4,
                            ),
                          ),

                          child: ClipOval(
                            child: Image.asset(
                              avatar,

                              width: double.infinity,
                              height: double.infinity,

                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        if (isSelected)
                          const Positioned(
                            right: 0,
                            bottom: 0,

                            child: CircleAvatar(
                              radius: 16,

                              backgroundColor:
                              Colors.greenAccent,

                              child: Icon(
                                Icons.check,
                                color: Colors.black,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.greenAccent,

                    foregroundColor:
                    Colors.black,

                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 16,
                    ),

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(16),
                    ),
                  ),

                  child: const Text(
                    'Done',

                    style: TextStyle(
                      fontSize: 17,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void showLogoutConfirmation() {
    final isDark = widget.isDarkMode;

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          backgroundColor:
          isDark ? const Color(0xFF17353B) : Colors.white,

          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(25),
          ),

          contentPadding:
          const EdgeInsets.all(24),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              const Text(
                '👋',

                style: TextStyle(
                  fontSize: 55,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'Logout from EcoTrack?',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? Colors.white
                      : Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Are you sure you want to logout from your account?',

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: isDark
                      ? Colors.white70
                      : Colors.black54,
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: logout,

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.redAccent,

                    foregroundColor:
                    Colors.white,

                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                  ),

                  child: const Text('Yes, Logout'),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,

                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child:
                  const Text('Stay Logged In'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> logout() async {
    await AuthService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,

      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),

          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;

    final backgroundColor =
    isDark
        ? const Color(0xFF071B20)
        : const Color(0xFFF5F7F6);

    final cardColor =
    isDark
        ? const Color(0xFF102B32)
        : Colors.white;

    final primaryText =
    isDark
        ? Colors.white
        : Colors.black87;

    final secondaryText =
    isDark
        ? Colors.white70
        : Colors.black54;

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,
        titleSpacing: 0,
        automaticallyImplyLeading: false,

        title: Text(
          'Profile',

          style: TextStyle(
            color: primaryText,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.edit,
              color: Colors.greenAccent,
            ),

            onPressed: () {
              editField(
                title: 'Name',
                currentValue: userName,

                onSave: (value) {
                  userName = value;
                },
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            /// PROFILE HEADER
            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: cardColor,

                borderRadius:
                BorderRadius.circular(25),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: 0.08,
                    ),

                    blurRadius: 15,
                  ),
                ],
              ),

              child: Row(
                children: [
                  /// AVATAR
                  Stack(
                    children: [
                      Container(
                        width: 125,
                        height: 125,

                        padding:
                        const EdgeInsets.all(4),

                        decoration:
                        const BoxDecoration(
                          shape: BoxShape.circle,

                          gradient:
                          LinearGradient(
                            colors: [
                              Colors.greenAccent,
                              Colors.green,
                            ],
                          ),
                        ),

                        child: ClipOval(
                          child: Image.asset(
                            selectedAvatar,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      Positioned(
                        right: 0,
                        bottom: 0,

                        child: GestureDetector(
                          onTap: showAvatarPicker,

                          child: Container(
                            padding:
                            const EdgeInsets.all(10),

                            decoration:
                            BoxDecoration(
                              shape: BoxShape.circle,

                              color: const Color(
                                0xFF17353B,
                              ),

                              border: Border.all(
                                color: Colors.greenAccent,
                                width: 2,
                              ),
                            ),

                            child: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 18),

                  /// DETAILS
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Text(
                          userName,

                          maxLines: 1,

                          overflow:
                          TextOverflow.ellipsis,

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 21,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          '@$userUsername',

                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            Icon(
                              Icons.email_outlined,

                              color: secondaryText,

                              size: 17,
                            ),

                            const SizedBox(width: 5),

                            Expanded(
                              child: Text(
                                userEmail,

                                overflow:
                                TextOverflow.ellipsis,

                                style: TextStyle(
                                  color: secondaryText,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        Container(
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),

                          decoration:
                          BoxDecoration(
                            color:
                            Colors.greenAccent,

                            borderRadius:
                            BorderRadius.circular(
                              20,
                            ),
                          ),

                          child: const Row(
                            mainAxisSize:
                            MainAxisSize.min,

                            children: [
                              Icon(
                                Icons.eco,
                                size: 16,
                                color: Colors.black,
                              ),

                              SizedBox(width: 5),

                              Text(
                                'Green Warrior',

                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// ACCOUNT
            _sectionTitle(
              'Account',
              primaryText,
            ),

            const SizedBox(height: 10),

            _profileCard(
              cardColor: cardColor,

              icon: Icons.person_outline,

              title: 'Name',

              subtitle: userName,

              textColor: primaryText,

              subtitleColor: secondaryText,

              onTap: () {
                editField(
                  title: 'Name',
                  currentValue: userName,

                  onSave: (value) {
                    userName = value;
                  },
                );
              },
            ),

            _profileCard(
              cardColor: cardColor,

              icon: Icons.alternate_email,

              title: 'Username',

              subtitle: userUsername,

              textColor: primaryText,

              subtitleColor: secondaryText,

              onTap: () {
                editField(
                  title: 'Username',
                  currentValue: userUsername,

                  onSave: (value) {
                    userUsername = value;
                  },
                );
              },
            ),

            _profileCard(
              cardColor: cardColor,

              icon: Icons.email_outlined,

              title: 'Email',

              subtitle: userEmail,

              textColor: primaryText,

              subtitleColor: secondaryText,

              onTap: () {
                editField(
                  title: 'Email',
                  currentValue: userEmail,

                  onSave: (value) {
                    userEmail = value;
                  },
                );
              },
            ),

            _profileCard(
              cardColor: cardColor,

              icon: Icons.notes,

              title: 'Bio',

              subtitle: userBio,

              textColor: primaryText,

              subtitleColor: secondaryText,

              onTap: () {
                editField(
                  title: 'Bio',
                  currentValue: userBio,
                  maxLines: 3,

                  onSave: (value) {
                    userBio = value;
                  },
                );
              },
            ),

            const SizedBox(height: 25),

            /// SETTINGS
            _sectionTitle(
              'Settings',
              primaryText,
            ),

            const SizedBox(height: 10),

            _profileCard(
              cardColor: cardColor,

              icon: Icons.notifications_outlined,

              title: 'Notifications',

              subtitle:
              'Manage your notifications',

              textColor: primaryText,

              subtitleColor: secondaryText,

              onTap: () {
                _comingSoon(
                  'Notifications',
                );
              },
            ),

            _profileCard(
              cardColor: cardColor,

              icon: Icons.settings_outlined,

              title: 'Settings',

              subtitle:
              'Customize your experience',

              textColor: primaryText,

              subtitleColor: secondaryText,

              onTap: () {
                _comingSoon('Settings');
              },
            ),

            _profileCard(
              cardColor: cardColor,

              icon: Icons.help_outline,

              title: 'Help & Support',

              subtitle:
              'Get help or contact us',

              textColor: primaryText,

              subtitleColor: secondaryText,

              onTap: () {
                _comingSoon(
                  'Help & Support',
                );
              },
            ),

            const SizedBox(height: 25),

            /// LOGOUT
            SizedBox(
              width: double.infinity,
              height: 55,

              child: OutlinedButton.icon(
                onPressed:
                showLogoutConfirmation,

                icon: const Icon(
                  Icons.logout,
                ),

                label: const Text(
                  'Logout',

                  style: TextStyle(
                    fontSize: 17,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                style:
                OutlinedButton.styleFrom(
                  foregroundColor:
                  Colors.redAccent,

                  side: const BorderSide(
                    color: Colors.redAccent,
                  ),

                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(18),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// FOOTER
            RichText(
              text: TextSpan(
                style: TextStyle(
                  color: secondaryText,
                  fontSize: 15,
                ),

                children: const [
                  TextSpan(
                    text: 'Made with ',
                  ),

                  TextSpan(
                    text: '❤️',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  TextSpan(
                    text: ' by ARYAN',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(
      String title,
      Color textColor,
      ) {
    return Align(
      alignment: Alignment.centerLeft,

      child: Text(
        title,

        style: TextStyle(
          color: textColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _profileCard({
    required Color cardColor,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color textColor,
    required Color subtitleColor,
    required VoidCallback onTap,
  }) {
    return Container(
      margin:
      const EdgeInsets.only(bottom: 10),

      decoration: BoxDecoration(
        color: cardColor,

        borderRadius:
        BorderRadius.circular(18),
      ),

      child: ListTile(
        onTap: onTap,

        leading: Icon(
          icon,
          color: Colors.greenAccent,
        ),

        title: Text(
          title,

          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          subtitle,

          maxLines: 2,

          overflow:
          TextOverflow.ellipsis,

          style: TextStyle(
            color: subtitleColor,
          ),
        ),

        trailing: Icon(
          Icons.chevron_right,
          color: subtitleColor,
        ),
      ),
    );
  }

  void _comingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$feature features coming soon 🚀',
        ),
      ),
    );
  }
}
