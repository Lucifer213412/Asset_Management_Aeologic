import 'package:assest_managment/domain/model/create_user/create_user_model.dart';


class UserService {
  // Simulated user list
  static final List<UserModel> _dummyUsers = [
    UserModel(
      id: 1,
      userName: 'John Doe',
      email: 'john@example.com',
      phone: '1234567890',
      password: 'password123',
      organizationId: 1,
      branchId: 1,
      departmentId: 1,
      userType: 'Admin',
      status: 'Active',
    ),
    UserModel(
      id: 2,
      userName: 'Jane Smith',
      email: 'jane@example.com',
      phone: '0987654321',
      password: 'secret321',
      organizationId: 2,
      branchId: 3,
      departmentId: 2,
      userType: 'User',
      status: 'Inactive',
    ),
  ];

  static Future<List<UserModel>> fetchUsers() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate delay
    return List<UserModel>.from(_dummyUsers);
  }

  static Future<void> addUser(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _dummyUsers.add(user);
  }

  static Future<void> updateUser(UserModel updatedUser) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _dummyUsers.indexWhere((user) => user.id == updatedUser.id);
    if (index != -1) {
      _dummyUsers[index] = updatedUser;
    }
  }

  static Future<void> deleteUser(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _dummyUsers.removeWhere((user) => user.id == id);
  }

  static Future<List<String>> getUserTypes() async {
    return ['Super Admin', 'Admin', 'User'];
  }

  static Future<List<String>> getUserStatuses() async {
    return ['Active', 'Inactive'];
  }
}
