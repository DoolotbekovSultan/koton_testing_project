import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Gap {
  const Gap._();

  /// Dynamic
  static SizedBox h(double height) => SizedBox(height: height.h);
  static SizedBox w(double width) => SizedBox(width: width.w);

  /// Constants (часто используемые)
  static final SizedBox h4 = SizedBox(height: 4.h);
  static final SizedBox h8 = SizedBox(height: 8.h);
  static final SizedBox h12 = SizedBox(height: 12.h);
  static final SizedBox h16 = SizedBox(height: 16.h);
  static final SizedBox h20 = SizedBox(height: 20.h);
  static final SizedBox h24 = SizedBox(height: 24.h);
  static final SizedBox h32 = SizedBox(height: 32.h);
  static final SizedBox h40 = SizedBox(height: 40.h);

  static final SizedBox w4 = SizedBox(width: 4.w);
  static final SizedBox w8 = SizedBox(width: 8.w);
  static final SizedBox w12 = SizedBox(width: 12.w);
  static final SizedBox w16 = SizedBox(width: 16.w);
  static final SizedBox w20 = SizedBox(width: 20.w);
  static final SizedBox w24 = SizedBox(width: 24.w);
  static final SizedBox w32 = SizedBox(width: 32.w);
  static final SizedBox w40 = SizedBox(width: 40.w);
}