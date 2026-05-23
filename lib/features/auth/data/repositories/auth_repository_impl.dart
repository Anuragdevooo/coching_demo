import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/login_request_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  Future<User> login({required String email, required String password}) async {
    final response = await _remote.login(
      LoginRequestModel(email: email, password: password),
    );
    return response.toEntity();
  }
}
