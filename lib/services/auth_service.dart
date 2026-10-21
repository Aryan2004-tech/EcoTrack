import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Future<void> register(
      String name,
      String email,
      String password,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('name', name);
    await prefs.setString('email', email);
    await prefs.setString('password', password);

    await prefs.setString('username', name.toLowerCase().replaceAll(' ', ''));
    await prefs.setString(
      'bio',
      'Passionate about a cleaner and greener tomorrow.',
    );

    await prefs.setString(
      'avatar',
      'assets/avatars/avatar1.png',
    );

    await prefs.setBool('logged_in', true);
  }

  static Future<bool> login(
      String email,
      String password,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final savedEmail = prefs.getString('email');
    final savedPassword = prefs.getString('password');

    if (email == savedEmail && password == savedPassword) {
      await prefs.setBool('logged_in', true);
      return true;
    }

    return false;
  }

  static Future<String?> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('name');
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('email');
  }

  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  static Future<String?> getBio() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('bio');
  }

  static Future<String?> getAvatar() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('avatar') ??
        'assets/avatars/avatar1.png';
  }

  static Future<void> updateProfile({
    required String name,
    required String username,
    required String email,
    required String bio,
    required String avatar,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('name', name);
    await prefs.setString('username', username);
    await prefs.setString('email', email);
    await prefs.setString('bio', bio);
    await prefs.setString('avatar', avatar);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool('logged_in') ?? false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('logged_in', false);
  }
}