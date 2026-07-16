import '../../core/base/usecase.dart';
import '../entities/hotel_entities.dart';

abstract class AuthRepository {
  Future<Result<UserEntity>> login(String email, String password, bool rememberMe);
  Future<Result<UserEntity>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String passwordConfirmation,
  });
  Future<Result<void>> logout();
  Future<Result<void>> forgotPassword(String email);
  Future<Result<void>> resetPassword(String email, String otp, String newPassword);
  Future<Result<void>> changePassword(String currentPassword, String newPassword);
  Future<Result<UserEntity?>> getCurrentUser();
  Future<Result<void>> updateProfile(String name, String phone, String address);
}
