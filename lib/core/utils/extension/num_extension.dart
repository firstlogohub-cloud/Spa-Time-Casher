import 'package:flutter_screenutil/flutter_screenutil.dart';

extension NumExtension on num {
  double get h => SizeExtension(this).h.r;
  double get w => SizeExtension(this).w.r;
  double get sp => SizeExtension(this).sp.r;

}
