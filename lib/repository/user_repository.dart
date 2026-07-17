import '../dto/user_dto.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserRepository {

  final ApiService apiService = ApiService();

  Future<List<UserModel>> getUsers() async {

    final data = await apiService.getUsers();

    return data
        .map<UserModel>((e) => UserDTO.fromJson(e))
        .toList();
  }
}