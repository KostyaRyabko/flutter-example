import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';

class AppProvider extends ChangeNotifier {
  final _userService = UserService();

  String? _token;
  String? get token => _token;

  List<UserProfile> _profiles = [];
  List<UserProfile> get profiles => _profiles;

  List<UserProfile> _liked = [];
  List<UserProfile> get liked => _liked;

  List<UserProfile> _disliked = [];
  List<UserProfile> get disliked => _disliked;

  bool isLoading = false;

  Future<void> initializeApp() async {
    await _loadToken();
  }

  Future<void> register(String email, String password) async {
    final result = await AuthService.register(email, password);
    _token = result['token'];
    await _saveToken(_token!);
    notifyListeners();
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
    notifyListeners();
  }

  Future<void> loadProfiles() async {
    isLoading = true;
    notifyListeners();
    _profiles = await _userService.fetchProfiles();
    isLoading = false;
    notifyListeners();
  }

  void likeProfile(UserProfile profile) {
    _liked.add(profile);
    _profiles.remove(profile);
    notifyListeners();
  }

  void dislikeProfile(UserProfile profile) {
    _disliked.add(profile);
    _profiles.remove(profile);
    notifyListeners();
  }
}
