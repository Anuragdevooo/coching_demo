import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_usecase.dart';

enum LoginStatus { idle, loading, success, failure }

class LoginController extends ChangeNotifier {
  LoginController(this._loginUseCase);

  final LoginUseCase _loginUseCase;

  LoginStatus _status = LoginStatus.idle;
  String? _errorMessage;
  User? _user;

  LoginStatus get status => _status;
  String? get errorMessage => _errorMessage;
  User? get user => _user;
  bool get isLoading => _status == LoginStatus.loading;

  Future<void> login({required String email, required String password}) async {
    _status = LoginStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _loginUseCase(email: email, password: password);
      _user = user;
      _status = LoginStatus.success;
      developer.log(
        'Login success: id=${user.id}, email=${user.email}, '
        'name=${user.name}, token=${user.token}',
        name: 'auth.login',
      );
    } on Failure catch (e) {
      _errorMessage = e.message;
      _status = LoginStatus.failure;
      developer.log('Login failed: ${e.message}', name: 'auth.login');
    } catch (e) {
      _errorMessage = 'Something went wrong. Please try again.';
      _status = LoginStatus.failure;
      developer.log('Login failed (unhandled): $e', name: 'auth.login');
    } finally {
      notifyListeners();
    }
  }

  void reset() {
    _status = LoginStatus.idle;
    _errorMessage = null;
    notifyListeners();
  }
}
