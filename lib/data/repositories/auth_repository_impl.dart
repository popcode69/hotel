import 'dart:convert';
import '../../core/base/usecase.dart';
import '../../core/errors/failures.dart';
import '../../core/network/api_client.dart';
import '../../core/storage/local_storage.dart';
import '../../domain/entities/hotel_entities.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final LocalStorage _localStorage;
  final ApiClient _apiClient;

  AuthRepositoryImpl(this._localStorage, this._apiClient);

  @override
  Future<Result<UserEntity>> login(String email, String password, bool rememberMe) async {
    try {
      final response = await _apiClient.post('/auth/login', {
        'email': email,
        'password': password,
      });

      if (response != null && response['data'] != null) {
        final userData = response['data']['user'];
        final token = response['data']['token'];
        
        final userModel = UserModel.fromJson(userData);
        
        // Save to local storage
        await _localStorage.setLoggedIn(true);
        await _localStorage.setRememberMe(rememberMe);
        await _localStorage.setToken(token);
        await _localStorage.setUserProfile(userModel.toJson());
        
        // Set token in ApiClient for authenticated requests
        _apiClient.setAuthToken(token);

        return SuccessState(userModel);
      } else {
        final message = response?['message'] ?? 'Login failed';
        return ErrorState(ServerFailure(message));
      }
    } on ApiException catch (e) {
      String errMsg = e.message;
      if (e.responseBody != null) {
        try {
          final decoded = jsonDecode(e.responseBody);
          if (decoded['message'] != null) {
            errMsg = decoded['message'];
          } else if (decoded['errors'] != null) {
            final errors = decoded['errors'] as Map<String, dynamic>;
            errMsg = errors.values.map((v) => (v as List).join(', ')).join('\n');
          }
        } catch (_) {}
      }
      return ErrorState(ServerFailure(errMsg));
    } catch (e) {
      return ErrorState(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<UserEntity>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _apiClient.post('/auth/register', {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'password_confirmation': passwordConfirmation,
      });

      if (response != null && response['data'] != null) {
        final userData = response['data']['user'];
        final token = response['data']['token'];
        
        final userModel = UserModel.fromJson(userData);
        
        // Save to local storage
        await _localStorage.setLoggedIn(true);
        await _localStorage.setToken(token);
        await _localStorage.setUserProfile(userModel.toJson());
        
        // Set token in ApiClient for authenticated requests
        _apiClient.setAuthToken(token);

        return SuccessState(userModel);
      } else {
        final message = response?['message'] ?? 'Registration failed';
        return ErrorState(ServerFailure(message));
      }
    } on ApiException catch (e) {
      String errMsg = e.message;
      if (e.responseBody != null) {
        try {
          final decoded = jsonDecode(e.responseBody);
          if (decoded['message'] != null) {
            errMsg = decoded['message'];
          } else if (decoded['errors'] != null) {
            final errors = decoded['errors'] as Map<String, dynamic>;
            errMsg = errors.values.map((v) => (v as List).join(', ')).join('\n');
          }
        } catch (_) {}
      }
      return ErrorState(ServerFailure(errMsg));
    } catch (e) {
      return ErrorState(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> logout() async {
    await _localStorage.clearSession();
    _apiClient.clearAuthToken();
    return const SuccessState(null);
  }

  @override
  Future<Result<void>> forgotPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (email.contains('@') && email.contains('.')) {
      return const SuccessState(null);
    } else {
      return const ErrorState(ValidationFailure('Please enter a valid email address.'));
    }
  }

  @override
  Future<Result<void>> resetPassword(String email, String otp, String newPassword) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (otp == '1234' || otp == '123456') {
      return const SuccessState(null);
    } else {
      return const ErrorState(ValidationFailure('Invalid OTP. Use 1234 or 123456.'));
    }
  }

  @override
  Future<Result<void>> changePassword(String currentPassword, String newPassword) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (currentPassword == '123456') {
      return const SuccessState(null);
    } else {
      return const ErrorState(ValidationFailure('Current password is incorrect.'));
    }
  }

  @override
  Future<Result<UserEntity?>> getCurrentUser() async {
    if (_localStorage.isLoggedIn) {
      final profile = _localStorage.getUserProfile();
      if (profile != null) {
        return SuccessState(UserModel.fromJson(profile));
      }
    }
    return const SuccessState(null);
  }

  @override
  Future<Result<void>> updateProfile(String name, String phone, String address) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final profile = _localStorage.getUserProfile();
    if (profile != null) {
      final user = UserModel.fromJson(profile);
      final updatedUser = UserModel(
        id: user.id,
        name: name,
        email: user.email,
        phone: phone,
        avatarUrl: user.avatarUrl,
        address: address,
      );
      await _localStorage.setUserProfile(updatedUser.toJson());
      return const SuccessState(null);
    }
    return const ErrorState(ServerFailure('No active user session.'));
  }
}
