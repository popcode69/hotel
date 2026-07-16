import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';
import '../../app/widgets/custom_dialogs.dart';
import '../../domain/entities/hotel_entities.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

class AuthController extends GetxController {
  final LoginUseCase _loginUseCase = Get.find<LoginUseCase>();
  final RegisterUseCase _registerUseCase = Get.find<RegisterUseCase>();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  // Text Editing Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  // Registration Controllers
  final registerNameController = TextEditingController();
  final registerEmailController = TextEditingController();
  final registerPhoneController = TextEditingController();
  final registerPasswordController = TextEditingController();
  final registerConfirmPasswordController = TextEditingController();
  
  // Forgot Password & Reset
  final forgotEmailController = TextEditingController();
  final otpController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Change Password
  final currentPasswordController = TextEditingController();
  final changeNewPasswordController = TextEditingController();
  final changeConfirmPasswordController = TextEditingController();

  // Profile Edit
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  // Reactive variables
  final isLoading = false.obs;
  final registerIsLoading = false.obs;
  final rememberMe = false.obs;
  final currentUser = Rxn<UserEntity>();

  @override
  void onInit() {
    super.onInit();
    loadCurrentUser();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    registerNameController.dispose();
    registerEmailController.dispose();
    registerPhoneController.dispose();
    registerPasswordController.dispose();
    registerConfirmPasswordController.dispose();
    forgotEmailController.dispose();
    otpController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    currentPasswordController.dispose();
    changeNewPasswordController.dispose();
    changeConfirmPasswordController.dispose();
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.onClose();
  }

  void loadCurrentUser() async {
    final res = await _authRepository.getCurrentUser();
    if (res.isSuccess) {
      currentUser.value = res.data;
      if (res.data != null) {
        nameController.text = res.data!.name;
        phoneController.text = res.data!.phone;
        addressController.text = res.data!.address;
      }
    }
  }

  void login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'Please enter both email and password.',
      );
      return;
    }

    isLoading.value = true;
    final res = await _loginUseCase(LoginParams(
      email: email,
      password: password,
      rememberMe: rememberMe.value,
    ));
    isLoading.value = false;

    if (res.isSuccess) {
      currentUser.value = res.data;
      nameController.text = res.data.name;
      phoneController.text = res.data.phone;
      addressController.text = res.data.address;
      
      Get.offAllNamed(Routes.DASHBOARD);
    } else {
      CustomDialogs.showError(
        title: 'Login Failed',
        description: res.failure.message,
      );
    }
  }

  void register() async {
    final name = registerNameController.text.trim();
    final email = registerEmailController.text.trim();
    final phone = registerPhoneController.text.trim();
    final password = registerPasswordController.text;
    final confirm = registerConfirmPasswordController.text;

    if (name.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty || confirm.isEmpty) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'Please fill in all registration fields.',
      );
      return;
    }

    if (password != confirm) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'Passwords do not match.',
      );
      return;
    }

    registerIsLoading.value = true;
    final res = await _registerUseCase(RegisterParams(
      name: name,
      email: email,
      phone: phone,
      password: password,
      passwordConfirmation: confirm,
    ));
    registerIsLoading.value = false;

    if (res.isSuccess) {
      currentUser.value = res.data;
      nameController.text = res.data.name;
      phoneController.text = res.data.phone;
      addressController.text = res.data.address;

      // Clear register form
      registerNameController.clear();
      registerEmailController.clear();
      registerPhoneController.clear();
      registerPasswordController.clear();
      registerConfirmPasswordController.clear();

      Get.offAllNamed(Routes.DASHBOARD);
    } else {
      CustomDialogs.showError(
        title: 'Registration Failed',
        description: res.failure.message,
      );
    }
  }

  void sendForgotPasswordOtp() async {
    final email = forgotEmailController.text.trim();
    if (email.isEmpty) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'Please enter your registered email address.',
      );
      return;
    }

    isLoading.value = true;
    final res = await _authRepository.forgotPassword(email);
    isLoading.value = false;

    if (res.isSuccess) {
      CustomDialogs.showSuccess(
        title: 'OTP Sent',
        description: 'Verification OTP has been sent to $email. Use code 1234.',
        buttonText: 'Enter OTP',
        onPressed: () => Get.toNamed(Routes.OTP),
      );
    } else {
      CustomDialogs.showError(
        title: 'Error',
        description: res.failure.message,
      );
    }
  }

  void verifyOtp() async {
    final otp = otpController.text.trim();
    if (otp.isEmpty || otp.length < 4) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'Please enter a valid 4-digit OTP.',
      );
      return;
    }

    isLoading.value = true;
    // OTP simulation verify
    await Future.delayed(const Duration(milliseconds: 600));
    isLoading.value = false;

    if (otp == '1234' || otp == '123456') {
      Get.toNamed(Routes.RESET_PASSWORD);
    } else {
      CustomDialogs.showError(
        title: 'Verification Failed',
        description: 'Invalid OTP entered. Please use code 1234.',
      );
    }
  }

  void resetPassword() async {
    final newPassword = newPasswordController.text;
    final confirm = confirmPasswordController.text;

    if (newPassword.isEmpty || newPassword.length < 6) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'New password must be at least 6 characters long.',
      );
      return;
    }

    if (newPassword != confirm) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'Passwords do not match.',
      );
      return;
    }

    isLoading.value = true;
    final res = await _authRepository.resetPassword(
      forgotEmailController.text.trim(),
      otpController.text.trim(),
      newPassword,
    );
    isLoading.value = false;

    if (res.isSuccess) {
      CustomDialogs.showSuccess(
        title: 'Password Reset Successful',
        description: 'Your password has been reset successfully. Please log in with your new password.',
        buttonText: 'Go to Login',
        onPressed: () {
          // Clear forms
          forgotEmailController.clear();
          otpController.clear();
          newPasswordController.clear();
          confirmPasswordController.clear();
          Get.offAllNamed(Routes.LOGIN);
        },
      );
    } else {
      CustomDialogs.showError(
        title: 'Error',
        description: res.failure.message,
      );
    }
  }

  void changePassword() async {
    final current = currentPasswordController.text;
    final newPass = changeNewPasswordController.text;
    final confirm = changeConfirmPasswordController.text;

    if (current.isEmpty || newPass.isEmpty || confirm.isEmpty) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'All fields are required.',
      );
      return;
    }

    if (newPass.length < 6) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'New password must be at least 6 characters long.',
      );
      return;
    }

    if (newPass != confirm) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'New passwords do not match.',
      );
      return;
    }

    isLoading.value = true;
    final res = await _authRepository.changePassword(current, newPass);
    isLoading.value = false;

    if (res.isSuccess) {
      CustomDialogs.showSuccess(
        title: 'Success',
        description: 'Your password has been changed successfully.',
        buttonText: 'OK',
        onPressed: () {
          currentPasswordController.clear();
          changeNewPasswordController.clear();
          changeConfirmPasswordController.clear();
          Get.back();
        },
      );
    } else {
      CustomDialogs.showError(
        title: 'Error',
        description: res.failure.message,
      );
    }
  }

  void updateProfile() async {
    final name = nameController.text.trim();
    final phone = phoneController.text.trim();
    final address = addressController.text.trim();

    if (name.isEmpty || phone.isEmpty || address.isEmpty) {
      CustomDialogs.showError(
        title: 'Validation Error',
        description: 'All profile details must be filled.',
      );
      return;
    }

    isLoading.value = true;
    final res = await _authRepository.updateProfile(name, phone, address);
    isLoading.value = false;

    if (res.isSuccess) {
      loadCurrentUser();
      CustomDialogs.showSuccess(
        title: 'Profile Updated',
        description: 'Your profile details have been saved successfully.',
        buttonText: 'OK',
        onPressed: () => Get.back(),
      );
    } else {
      CustomDialogs.showError(
        title: 'Error',
        description: res.failure.message,
      );
    }
  }

  void logout() {
    CustomDialogs.showConfirmation(
      title: 'Logout',
      description: 'Are you sure you want to log out of StarHotels?',
      confirmText: 'Logout',
      cancelText: 'Cancel',
      onConfirm: () async {
        await _authRepository.logout();
        currentUser.value = null;
        emailController.clear();
        passwordController.clear();
        Get.offAllNamed(Routes.LOGIN);
      },
    );
  }
}
