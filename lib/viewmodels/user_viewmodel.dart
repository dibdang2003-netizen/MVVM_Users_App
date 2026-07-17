import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../repository/user_repository.dart';

class UserViewModel extends ChangeNotifier {

  final UserRepository repository = UserRepository();

  List<UserModel> users = [];

  bool isLoading = false;

  Future<void> loadUsers() async {

    isLoading = true;
    notifyListeners();

    users = await repository.getUsers();

    isLoading = false;
    notifyListeners();
  }
}