import 'package:get/get.dart';

import '../../presentation/authentication/login_view.dart';
import '../../presentation/authentication/register_view.dart';
import '../../presentation/authentication/forgot_password_view.dart';
import '../../presentation/authentication/otp_view.dart';
import '../../presentation/authentication/reset_password_view.dart';
import '../../presentation/dashboard/dashboard_view.dart';
import '../../presentation/hotel/hotel_list_view.dart';
import '../../presentation/hotel/hotel_detail_view.dart';
import '../../presentation/booking/booking_view.dart';
import '../../presentation/payment/payment_view.dart';
import '../../presentation/booking/booking_success_view.dart';
import '../../presentation/orders/order_detail_view.dart';
import '../../presentation/orders/add_services_view.dart';
import '../../presentation/profile/change_password_view.dart';
import '../../presentation/profile/edit_profile_view.dart';
import '../../presentation/settings/privacy_policy_view.dart';
import '../../presentation/settings/terms_conditions_view.dart';
import '../../presentation/splash/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.OTP,
      page: () => const OtpView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.DASHBOARD,
      page: () => const DashboardView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.HOTEL_LIST,
      page: () => const HotelListView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.HOTEL_DETAIL,
      page: () => const HotelDetailView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.BOOKING,
      page: () => const BookingView(),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: Routes.PAYMENT,
      page: () => const PaymentView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.SUCCESS,
      page: () => const BookingSuccessView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.ORDER_DETAIL,
      page: () => const OrderDetailView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.ADD_SERVICES,
      page: () => const AddServicesView(),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: Routes.CHANGE_PASSWORD,
      page: () => const ChangePasswordView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.EDIT_PROFILE,
      page: () => const EditProfileView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.PRIVACY_POLICY,
      page: () => const PrivacyPolicyView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.TERMS_CONDITIONS,
      page: () => const TermsConditionsView(),
      transition: Transition.rightToLeft,
    ),
  ];
}
