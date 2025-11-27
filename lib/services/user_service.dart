import '../models/user_profile.dart';

class UserService {
  Future<List<UserProfile>> fetchProfiles() async {
    await Future.delayed(Duration(seconds: 1));
    return [
      UserProfile(id: '1', name: 'Hanna', age: 25, imageUrl: 'https://example.com/1.jpg'),
      UserProfile(id: '2', name: 'Vic', age: 27, imageUrl: 'https://example.com/2.jpg'),
      UserProfile(id: '3', name: 'Maria', age: 22, imageUrl: 'https://example.com/3.jpg'),
    ];
  }
}
