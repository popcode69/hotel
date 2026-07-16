import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSpacing {
  AppSpacing._();

  // Spacing sizes
  static double get xs => 4.r;
  static double get s => 8.r;
  static double get m => 12.r;
  static double get l => 16.r;
  static double get xl => 24.r;
  static double get xxl => 32.r;
  static double get xxxl => 48.r;

  // Horizontal Sized Boxes
  static Widget get widthXS => SizedBox(width: xs);
  static Widget get widthS => SizedBox(width: s);
  static Widget get widthM => SizedBox(width: m);
  static Widget get widthL => SizedBox(width: l);
  static Widget get widthXL => SizedBox(width: xl);
  static Widget get widthXXL => SizedBox(width: xxl);

  // Vertical Sized Boxes
  static Widget get heightXS => SizedBox(height: xs);
  static Widget get heightS => SizedBox(height: s);
  static Widget get heightM => SizedBox(height: m);
  static Widget get heightL => SizedBox(height: l);
  static Widget get heightXL => SizedBox(height: xl);
  static Widget get heightXXL => SizedBox(height: xxl);
  static Widget get heightXXXL => SizedBox(height: xxxl);

  // Padding Edge Insets
  static EdgeInsets get paddingAllXS => EdgeInsets.all(xs);
  static EdgeInsets get paddingAllS => EdgeInsets.all(s);
  static EdgeInsets get paddingAllM => EdgeInsets.all(m);
  static EdgeInsets get paddingAllL => EdgeInsets.all(l);
  static EdgeInsets get paddingAllXL => EdgeInsets.all(xl);
  
  static EdgeInsets get paddingHV_S => EdgeInsets.symmetric(horizontal: s, vertical: xs);
  static EdgeInsets get paddingHV_M => EdgeInsets.symmetric(horizontal: m, vertical: s);
  static EdgeInsets get paddingHV_L => EdgeInsets.symmetric(horizontal: l, vertical: m);
  static EdgeInsets get paddingHV_XL => EdgeInsets.symmetric(horizontal: xl, vertical: l);

  static EdgeInsets get paddingH_S => EdgeInsets.symmetric(horizontal: s);
  static EdgeInsets get paddingH_M => EdgeInsets.symmetric(horizontal: m);
  static EdgeInsets get paddingH_L => EdgeInsets.symmetric(horizontal: l);
  static EdgeInsets get paddingH_XL => EdgeInsets.symmetric(horizontal: xl);

  static EdgeInsets get paddingV_S => EdgeInsets.symmetric(vertical: s);
  static EdgeInsets get paddingV_M => EdgeInsets.symmetric(vertical: m);
  static EdgeInsets get paddingV_L => EdgeInsets.symmetric(vertical: l);
  static EdgeInsets get paddingV_XL => EdgeInsets.symmetric(vertical: xl);
}
