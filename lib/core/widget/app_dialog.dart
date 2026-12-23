// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../theme/styles_manager.dart';
// import 'custom_text.dart';
//
// // ─── Constants ────────────────────────────────────────────────────────────────
// const _kBgColor = Color(0xFF2C2C2E);
// const _kDividerColor = Colors.white24;
// const _kActionColor = Color(0xFF0A84FF); // iOS system blue
//
// // ─── Public API ───────────────────────────────────────────────────────────────
//
// class AppDialog {
//   AppDialog._();
//
//   /// Shows a two-button confirmation dialog.
//   /// Returns `true` if the confirm button was pressed, `false` / `null` otherwise.
//   static Future<bool?> showConfirm({
//     required BuildContext context,
//     required String title,
//     String? message,
//     String? confirmLabel,
//     String? cancelLabel,
//     bool barrierDismissible = true,
//   }) {
//     return showDialog<bool>(
//       context: context,
//       barrierDismissible: barrierDismissible,
//       builder: (_) => _AppConfirmDialog(
//         title: title,
//         message: message,
//         confirmLabel: confirmLabel ?? 'تأكيد',
//         cancelLabel: cancelLabel ?? 'إلغاء',
//       ),
//     );
//   }
//
//   /// Shows a single-button alert / info dialog.
//   static Future<void> showAlert({
//     required BuildContext context,
//     required String title,
//     String? message,
//     String? okLabel,
//     bool barrierDismissible = true,   Function()? onPress,
//   }) {
//     return showDialog<void>(
//       context: context,
//       barrierDismissible: barrierDismissible,
//       builder: (_) => _AppAlertDialog(
//         title: title,
//         message: message,
//         okLabel: okLabel ?? 'حسناً',onPress: onPress,
//       ),
//     );
//   }
// }
//
// // ─── Confirm Dialog (2 buttons) ───────────────────────────────────────────────
//
// class _AppConfirmDialog extends StatelessWidget {
//   final String title;
//   final String? message;
//   final String confirmLabel;
//   final String cancelLabel;
//
//   const _AppConfirmDialog({
//     required this.title,
//     this.message,
//     required this.confirmLabel,
//     required this.cancelLabel,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.symmetric(horizontal: Sizes.size40.w),
//       child: Container(
//         width: Sizes.size270.w,
//         decoration: BoxDecoration(
//           color: _kBgColor,
//           borderRadius: BorderRadius.circular(SizeManager.s14),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // ── Header ──────────────────────────────────────────────────
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size20.h),
//               child: Column(
//                 children: [
//                   CustomText(
//                     title,
//                     style: StylesManager.semiBold(
//                       fontSize: FontManager.f17,
//                       color: Colors.white,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   if (message != null) ...[
//                     SizedBox(height: Sizes.size6.h),
//                     CustomText(
//                       message!,
//                       style: StylesManager.regular(
//                         fontSize: FontManager.f13,
//                         color: Colors.white.withOpacity(0.9),
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//
//             // ── Horizontal divider ───────────────────────────────────────
//             const Divider(
//               color: _kDividerColor,
//               height: 0.5,
//               thickness: 0.5,
//             ),
//
//             // ── Action buttons ───────────────────────────────────────────
//             IntrinsicHeight(
//               child: Row(
//                 children: [
//                   // Cancel
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () => Navigator.of(context).pop(false),
//                       style: TextButton.styleFrom(
//                         padding: EdgeInsets.symmetric(vertical: Sizes.size12.h),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.only(
//                             bottomLeft: Radius.circular(SizeManager.s14),
//                           ),
//                         ),
//                       ),
//                       child: CustomText(
//                         cancelLabel,
//                         style: StylesManager.medium(
//                           fontSize: FontManager.f16,
//                           color: _kActionColor,
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   // Vertical divider between buttons
//                   const VerticalDivider(
//                     color: _kDividerColor,
//                     width: 0.5,
//                     thickness: 0.5,
//                   ),
//
//                   // Confirm
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () => Navigator.of(context).pop(true),
//                       style: TextButton.styleFrom(
//                         padding: EdgeInsets.symmetric(vertical: Sizes.size12.h),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.only(
//                             bottomRight: Radius.circular(SizeManager.s14),
//                           ),
//                         ),
//                       ),
//                       child: CustomText(
//                         confirmLabel,
//                         style: StylesManager.medium(
//                           fontSize: FontManager.f16,
//                           color: _kActionColor,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ─── Alert Dialog (1 button) ──────────────────────────────────────────────────
//
// class _AppAlertDialog extends StatelessWidget {
//   final String title;
//   final String? message;
//   final String okLabel;
//  final Function()? onPress;
//   const _AppAlertDialog({
//     required this.title,
//     this.message,
//     required this.okLabel, this.onPress,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.symmetric(horizontal: Sizes.size40.w),
//       child: Container(
//         width: Sizes.size270.w,
//         decoration: BoxDecoration(
//           color: _kBgColor,
//           borderRadius: BorderRadius.circular(SizeManager.s14),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // ── Header ──────────────────────────────────────────────────
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size20.h),
//               child: Column(
//                 children: [
//                   CustomText(
//                     title,
//                     style: StylesManager.semiBold(
//                       fontSize: FontManager.f17,
//                       color: Colors.white,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   if (message != null) ...[
//                     SizedBox(height: Sizes.size6.h),
//                     CustomText(
//                       message!,
//                       style: StylesManager.regular(
//                         fontSize: FontManager.f13,
//                         color: Colors.white.withOpacity(0.9),
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//
//             // ── Horizontal divider ───────────────────────────────────────
//             const Divider(
//               color: _kDividerColor,
//               height: 0.5,
//               thickness: 0.5,
//             ),
//
//             // ── OK button ────────────────────────────────────────────────
//             SizedBox(
//               width: double.infinity,
//               child: TextButton(
//                 onPressed: onPress ?? () => Navigator.of(context).pop(),
//                 style: TextButton.styleFrom(
//                   padding: EdgeInsets.symmetric(vertical: Sizes.size12.h),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.only(
//                       bottomLeft: Radius.circular(SizeManager.s14),
//                       bottomRight: Radius.circular(SizeManager.s14),
//                     ),
//                   ),
//                 ),
//                 child: CustomText(
//                   okLabel,
//                   style: StylesManager.medium(
//                     fontSize: FontManager.f16,
//                     color: _kActionColor,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//////
import 'package:easy_localization/easy_localization.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';

import '../theme/styles_manager.dart';
import 'custom_text.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/size_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

// // ─── Constants ────────────────────────────────────────────────────────────────
// const _kBgColor = Colors.white;
// final _kDividerColor = AppColors.gray70;
//  final _kActionColor = AppColors.thirdPrimaryColor;
//
// // Gradient colors matching app theme
// final _kGradientStart = AppColors.primaryColor;
// final _kGradientMid   = AppColors.thirdPrimaryColor;
// final _kGradientEnd   = AppColors.secondPrimaryColor;
//
// // ─── Public API ───────────────────────────────────────────────────────────────
//
// class AppDialog {
//   AppDialog._();
//
//   /// Shows a two-button confirmation dialog.
//   /// Returns `true` if the confirm button was pressed, `false` / `null` otherwise.
//   static Future<bool?> showConfirm({
//     required BuildContext context,
//     required String title,
//     String? message,
//     String? confirmLabel,
//     String? cancelLabel,
//     bool barrierDismissible = true,
//   }) {
//     return showDialog<bool>(
//       context: context,
//       barrierDismissible: barrierDismissible,
//       builder: (_) => _AppConfirmDialog(
//         title: title,
//         message: message,
//         confirmLabel: confirmLabel ?? 'تأكيد',
//         cancelLabel: cancelLabel ?? 'إلغاء',
//       ),
//     );
//   }
//
//   /// Shows a single-button alert / info dialog.
//   static Future<void> showAlert({
//     required BuildContext context,
//     required String title,
//     String? message,
//     String? okLabel,
//     bool barrierDismissible = true,   Function()? onPress,
//   }) {
//     return showDialog<void>(
//       context: context,
//       barrierDismissible: barrierDismissible,
//       builder: (_) => _AppAlertDialog(
//         title: title,
//         message: message,
//         okLabel: okLabel ?? 'حسناً',onPress: onPress,
//       ),
//     );
//   }
// }
//
// // ─── Confirm Dialog (2 buttons) ───────────────────────────────────────────────
//
// class _AppConfirmDialog extends StatelessWidget {
//   final String title;
//   final String? message;
//   final String confirmLabel;
//   final String cancelLabel;
//
//   const _AppConfirmDialog({
//     required this.title,
//     this.message,
//     required this.confirmLabel,
//     required this.cancelLabel,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.symmetric(horizontal: Sizes.size40.w),
//       child: Container(
//         //width: Sizes.size270.w,
//         decoration: BoxDecoration(
//           color: _kBgColor,
//           borderRadius: BorderRadius.circular(SizeManager.s38),
//           border: Border.all(color: _kDividerColor),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // ── Gradient Header ──────────────────────────────────────────
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.symmetric(vertical: Sizes.size14.h),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(SizeManager.s38),
//                   topRight: Radius.circular(SizeManager.s38),
//                 ),
//                 gradient:  LinearGradient(
//                   colors: [_kGradientMid, _kGradientEnd, _kGradientStart],
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//               ),
//               child: CustomText(
//                 title,
//                 style: StylesManager.semiBold(
//                   fontSize: FontManager.f20,
//                   color: Colors.white,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//
//             // ── Body ────────────────────────────────────────────────────
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: Sizes.size0.w, vertical: Sizes.size20.h),
//               child: Column(
//                 children: [
//                   if (message != null)
//                     CustomText(
//                       message!,
//                       style: StylesManager.medium(
//                         fontSize: FontManager.f15,
//                         color: Colors.black87,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//
//                   SizedBox(height: Sizes.size20.h),
//
//                   // ── Pill Buttons ───────────────────────────────────────
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // Cancel
//                       _PillButton(
//                         label: cancelLabel,
//                         onPressed: () => Navigator.of(context).pop(false),
//                       ),
//
//                       // Confirm
//                       _PillButton(
//                         label: confirmLabel,
//                         onPressed: () => Navigator.of(context).pop(true),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// // ─── Reusable Pill Button ─────────────────────────────────────────────────────
//
// class _PillButton extends StatelessWidget {
//   final String label;
//   final VoidCallback onPressed;
//
//   const _PillButton({required this.label, required this.onPressed});
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: onPressed,
//       style: ElevatedButton.styleFrom(
//         //padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size12.h),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(SizeManager.s50),
//         ),
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         shadowColor: Colors.transparent,
//       ).copyWith(
//         backgroundColor: WidgetStateProperty.all(Colors.transparent),
//       ),
//       child: Ink(
//         decoration: BoxDecoration(
//           gradient:  LinearGradient(
//             colors: [_kGradientMid, _kGradientEnd, _kGradientStart],
//             begin: Alignment.centerLeft,
//             end: Alignment.centerRight,
//           ),
//           borderRadius: BorderRadius.circular(SizeManager.s50),
//         ),
//         child: Container(
//           height: Sizes.size40.h,width: Sizes.size75.w,
//          //padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size10.h),
//           child: Center(
//             child: CustomText(
//               label,
//               style: StylesManager.medium(
//                 fontSize: FontManager.f16,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
// class _AppAlertDialog extends StatelessWidget {
//   final String title;
//   final String? message;
//   final String okLabel;
//   final Function()? onPress;
//   const _AppAlertDialog({
//     required this.title,
//     this.message,
//     required this.okLabel, this.onPress,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.symmetric(horizontal: Sizes.size40.w),
//       child: Container(
//        // width: Sizes.size270.w,
//         decoration: BoxDecoration(
//           color: _kBgColor,
//           borderRadius: BorderRadius.circular(SizeManager.s38),
//           border: Border.all(color: _kDividerColor),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // ── Gradient Header ──────────────────────────────────────────
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.symmetric(vertical: Sizes.size14.h),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(SizeManager.s38),
//                   topRight: Radius.circular(SizeManager.s38),
//                 ),
//                 gradient:  LinearGradient(
//                   colors:[_kGradientMid, _kGradientEnd, _kGradientStart],
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//               ),
//               child: CustomText(
//                 title,
//                 style: StylesManager.semiBold(
//                   fontSize: FontManager.f20,
//                   color: Colors.white,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//
//             // ── Body ────────────────────────────────────────────────────
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size20.h),
//               child: Column(
//                 children: [
//                   if (message != null)
//                     CustomText(
//                       message!,
//                       style: StylesManager.medium(
//                         fontSize: FontManager.f15,
//                         color: Colors.black87,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//
//                   SizedBox(height: Sizes.size20.h),
//
//                   // ── Pill OK Button ────────────────────────────────────
//                   _PillButton(
//                     label: okLabel,
//                     onPressed: onPress ?? () => Navigator.of(context).pop(),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
////////
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../theme/styles_manager.dart';
// import 'custom_text.dart';
//
// // ─── Constants ────────────────────────────────────────────────────────────────
//
// const _kBorderRadius = 38.0;
// const _kHeaderFontSize = 20.0;
// const _kBodyFontSize = 15.0;
// const _kButtonFontSize = 16.0;
// const _kButtonHeight = 40.0;
// const _kButtonMinWidth = 90.0;
//
// LinearGradient get _kGradient => LinearGradient(
//   colors: [
//     AppColors.thirdPrimaryColor,
//     AppColors.secondPrimaryColor,
//     AppColors.primaryColor,
//   ],
//   begin: Alignment.centerLeft,
//   end: Alignment.centerRight,
// );
//
// // ─── Public API ───────────────────────────────────────────────────────────────
//
// class AppDialog {
//   AppDialog._();
//
//   /// Returns `true` if confirmed, `false` / `null` otherwise.
//   static Future<bool?> showConfirm({
//     required BuildContext context,
//     required String title,
//     String? message,
//     String? confirmLabel,
//     String? cancelLabel,
//     bool barrierDismissible = true,
//   }) {
//     return showDialog<bool>(
//       context: context,
//       barrierDismissible: barrierDismissible,
//       builder: (_) => _AppConfirmDialog(
//         title: title,
//         message: message,
//         confirmLabel: confirmLabel ?? 'تأكيد',
//         cancelLabel: cancelLabel ?? 'إلغاء',
//       ),
//     );
//   }
//
//   static Future<void> showAlert({
//     required BuildContext context,
//     required String title,
//     String? message,
//     String? okLabel,
//     bool barrierDismissible = true,
//     VoidCallback? onPress,
//   }) {
//     return showDialog<void>(
//       context: context,
//       barrierDismissible: barrierDismissible,
//       builder: (_) => _AppAlertDialog(
//         title: title,
//         message: message,
//         okLabel: okLabel ?? 'حسناً',
//         onPress: onPress,
//       ),
//     );
//   }
// }
//
// // ─── Dialog Shell ─────────────────────────────────────────────────────────────
// // Uses a GlobalKey to measure the rendered header height at runtime,
// // then shifts the body down exactly that amount — no hardcoded offsets.
//
// class _DialogShell extends StatefulWidget {
//   final String title;
//   final Widget body;
//
//   const _DialogShell({required this.title, required this.body});
//
//   @override
//   State<_DialogShell> createState() => _DialogShellState();
// }
//
// class _DialogShellState extends State<_DialogShell> {
//   final _headerKey = GlobalKey();
//   double _headerHeight = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     // Measure after first frame so Stack body aligns perfectly
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final box =
//       _headerKey.currentContext?.findRenderObject() as RenderBox?;
//       if (box != null && mounted) {
//         setState(() => _headerHeight = box.size.height);
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.symmetric(horizontal: Sizes.size40.w),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(_kBorderRadius.r),
//         child: Stack(
//           children: [
//             // ── White body (pushed down to clear the header) ─────────────
//             Container(
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(_kBorderRadius.r),
//                 border: Border.all(color: AppColors.gray70),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   SizedBox(height: _headerHeight),
//                   widget.body,
//                 ],
//               ),
//             ),
//
//             // ── Gradient header (measured via GlobalKey) ─────────────────
//             Positioned(
//               top: 0,
//               left: 0,
//               right: 0,
//               child: _GradientHeader(
//                 key: _headerKey,
//                 title: widget.title,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ─── Gradient Header ──────────────────────────────────────────────────────────
//
// class _GradientHeader extends StatelessWidget {
//   final String title;
//
//   const _GradientHeader({super.key, required this.title});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(vertical: Sizes.size14.h, horizontal: Sizes.size16.w),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(_kBorderRadius.r),
//           topRight: Radius.circular(_kBorderRadius.r),
//         ),
//         gradient: _kGradient,
//       ),
//       child: CustomText(
//         title,
//         style: StylesManager.semiBold(
//           fontSize: _kHeaderFontSize.sp,
//           color: Colors.white,
//         ),
//         textAlign: TextAlign.center,
//       ),
//     );
//   }
// }
//
// // ─── Confirm Dialog ───────────────────────────────────────────────────────────
//
// class _AppConfirmDialog extends StatelessWidget {
//   final String title;
//   final String? message;
//   final String confirmLabel;
//   final String cancelLabel;
//
//   const _AppConfirmDialog({
//     required this.title,
//     this.message,
//     required this.confirmLabel,
//     required this.cancelLabel,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return _DialogShell(
//       title: title,
//       body: Padding(
//         padding: EdgeInsets.fromLTRB(Sizes.size16.w, Sizes.size20.h, Sizes.size16.w, Sizes.size20.h),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             if (message != null) ...[
//               CustomText(
//                 message!,
//                 style: StylesManager.medium(
//                   fontSize: _kBodyFontSize.sp,
//                   color: Colors.black87,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: Sizes.size20.h),
//             ],
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _PillButton(
//                   label: cancelLabel,
//                   semanticsLabel: 'إلغاء العملية',
//                   onPressed: () => Navigator.of(context).pop(false),
//                 ),
//                 _PillButton(
//                   label: confirmLabel,
//                   semanticsLabel: 'تأكيد العملية',
//                   onPressed: () => Navigator.of(context).pop(true),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ─── Alert Dialog ─────────────────────────────────────────────────────────────
//
// class _AppAlertDialog extends StatelessWidget {
//   final String title;
//   final String? message;
//   final String okLabel;
//   final VoidCallback? onPress;
//
//   const _AppAlertDialog({
//     required this.title,
//     this.message,
//     required this.okLabel,
//     this.onPress,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return _DialogShell(
//       title: title,
//       body: Padding(
//         padding: EdgeInsets.fromLTRB(Sizes.size16.w, Sizes.size20.h, Sizes.size16.w, Sizes.size20.h),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             if (message != null) ...[
//               CustomText(
//                 message!,
//                 style: StylesManager.medium(
//                   fontSize: _kBodyFontSize.sp,
//                   color: Colors.black87,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: Sizes.size20.h),
//             ],
//             _PillButton(
//               label: okLabel,
//               semanticsLabel: okLabel,
//               onPressed: onPress ?? () => Navigator.of(context).pop(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ─── Pill Button ──────────────────────────────────────────────────────────────
//
// class _PillButton extends StatelessWidget {
//   final String label;
//   final String semanticsLabel;
//   final VoidCallback onPressed;
//
//   const _PillButton({
//     required this.label,
//     required this.semanticsLabel,
//     required this.onPressed,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Semantics(
//       label: semanticsLabel,
//       button: true,
//       child: InkWell(
//         onTap: onPressed,
//         borderRadius: BorderRadius.circular(SizeManager.s50),
//         child: Ink(
//           decoration: BoxDecoration(
//             gradient: _kGradient,
//             borderRadius: BorderRadius.circular(SizeManager.s50),
//           ),
//           child: Container(
//             constraints: BoxConstraints(
//               minHeight: _kButtonHeight.h,
//               minWidth: _kButtonMinWidth.w,
//             ),
//             padding: EdgeInsets.symmetric(horizontal: Sizes.size20.w),
//             alignment: Alignment.center,
//             child: CustomText(
//               label,
//               style: StylesManager.medium(
//                 fontSize: _kButtonFontSize.sp,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// ─── Constants ────────────────────────────────────────────────────────────
//
// Kept private to this file on purpose: these are dialog-specific theme
// tokens, not app-wide constants. If other widgets end up needing them,
// promote them to a shared theme/colors file instead of importing this one.
// ─── Constants ────────────────────────────────────────────────────────────
//
// Kept private to this file on purpose: these are dialog-specific theme
// tokens, not app-wide constants. If other widgets end up needing them,
// promote them to a shared theme/colors file instead of importing this one.

const _kBgColor = Colors.white;
final _kDividerColor = AppColors.gray70;
final _kActionColor = AppColors.thirdPrimaryColor;

// Gradient colors matching app theme.
final _kGradientStart = AppColors.primaryColor;
final _kGradientMid = AppColors.thirdPrimaryColor;
final _kGradientEnd = AppColors.secondPrimaryColor;

final _kHeaderGradient = LinearGradient(
  colors: [_kGradientMid, _kGradientEnd, _kGradientStart],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

// Default labels, overridable per call site.
String get _kDefaultConfirmLabel => LocaleKeys.confirm.tr();
String get _kDefaultCancelLabel => LocaleKeys.cancel.tr();
String get _kDefaultOkLabel => LocaleKeys.ok.tr();

// ─── Public API ──────────────────────────────────────────────────────────

class AppDialog {
  AppDialog._();

  /// Shows a two-button confirmation dialog.
  /// Returns `true` if the confirm button was pressed, `false`/`null`
  /// otherwise (dismissed via barrier or cancel).
  static Future<bool?> showConfirm({
    required BuildContext context,
    required String title,
    String? message,
    String? confirmLabel,
    String? cancelLabel,
    bool barrierDismissible = true,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => _AppDialogShell(
        title: title,
        message: message,
        actions: (ctx) => [
          _PillButton(
            label: cancelLabel ?? _kDefaultCancelLabel,
            filled: false,
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          _PillButton(
            label: confirmLabel ?? _kDefaultConfirmLabel,
            filled: true,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
  }

  static Future<String?> showReasonInput({
    required BuildContext context,
    required String title,
    String? message,
    String? hint,
    String? confirmLabel,
    String? cancelLabel,
  }) {
    return showDialog<String>(
      context: context,
      builder: (_) => _ReasonInputDialog(
        title: title,
        message: message,
        hint: hint,
        confirmLabel: confirmLabel ?? _kDefaultConfirmLabel,
        cancelLabel: cancelLabel ?? _kDefaultCancelLabel,
      ),
    );
  }

  /// Shows a single-button alert / info dialog.
  static Future<void> showAlert({
    required BuildContext context,
    required String title,
    String? message,
    String? okLabel,
    bool barrierDismissible = true,
    VoidCallback? onPress,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => _AppDialogShell(
        title: title,
        message: message,
        actions: (ctx) => [
          _PillButton(
            label: okLabel ?? _kDefaultOkLabel,
            filled: true,
            onPressed: onPress ?? () => Navigator.of(ctx).pop(),
          ),
        ],
      ),
    );
  }
}

// ─── Shared Dialog Shell ────────────────────────────────────────────────
//
// Both the confirm and alert dialogs are visually identical except for
// their action row (one button vs. two). Rather than duplicating the
// Dialog/Container/gradient-header/body scaffolding in two classes, that
// scaffolding lives here once. Callers just supply the buttons they need.
//
// Note: this is plain widget composition, not a Stack. A Stack would only
// make sense if elements needed to visually overlap (e.g. a badge pinned
// over a corner) — here everything is naturally vertical, so Column is the
// right tool.

class _AppDialogShell extends StatelessWidget {
  final String title;
  final String? message;
  final List<Widget> Function(BuildContext context) actions;

  final Widget? content;

  const _AppDialogShell({
    required this.title,
    required this.actions,
    this.message,
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: Sizes.size40.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SizeManager.s30),
        // Stack draws the white body and the gradient header as two
        // layers on top of each other instead of stacking them in a
        // Column. The body layer is full height from y=0, and the header
        // is Positioned at top:0 directly over it — so there is no seam
        // between two separately-laid-out boxes, no padding from a parent
        // Material/Dialog shape mismatch can sneak in between them, and no
        // gap can appear above the header because the header's top edge
        // IS the stack's top edge.
        child: Stack(
          children: [
            // ── Body layer (full size, white background + border) ──────
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: _kBgColor,borderRadius: BorderRadius.circular(SizeManager.s30),
                border: Border.all(color: _kDividerColor),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Spacer reserving the header's height so body content
                  // starts below it instead of being covered by it.
                  SizedBox(height: Sizes.size14.h * 2 + FontManager.f28),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Sizes.size16.w,
                      vertical: Sizes.size20.h,
                    ),
                    child: Column(
                      children: [
                        if (message != null) ...[
                          CustomText(
                            message!,
                            style: StylesManager.medium(
                              fontSize: FontManager.f15,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: Sizes.size20.h),
                        ],
                        if (content != null) ...[
                          content!,
                          SizedBox(height: Sizes.size20.h),
                        ],
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: actions(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // ── Header layer (pinned to the very top) ──────────────────
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _DialogHeader(title: title),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Gradient Header ────────────────────────────────────────────────────

class _DialogHeader extends StatelessWidget {
  final String title;

  const _DialogHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: Sizes.size14.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(SizeManager.s30),
          topRight: Radius.circular(SizeManager.s30),
        ),
        gradient: _kHeaderGradient,
      ),
      child: CustomText(
        title,
        style: StylesManager.semiBold(fontSize: FontManager.f20, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}

// ─── Reusable Pill Button ───────────────────────────────────────────────
//
// `filled` switches between the gradient-filled style (primary action,
// e.g. confirm/ok) and an outlined style (secondary action, e.g. cancel).
// Width is intentionally NOT fixed — the original Sizes.size75.w fixed width clipped
// longer labels (and didn't scale for Arabic strings, which often run
// wider than their English equivalents at the same font size). Each
// button now sizes to its own content with sensible min constraints and
// internal padding instead.

class _PillButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool filled;

  const _PillButton({
    required this.label,
    required this.onPressed,
    this.filled = true,
  });

  @override
  Widget build(BuildContext context) {
    final child = Container(
      constraints: BoxConstraints(minWidth: Sizes.size75.w, minHeight: Sizes.size40.h),
      padding: EdgeInsets.symmetric(horizontal: Sizes.size20.w, vertical: Sizes.size8.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: filled ? _kHeaderGradient : null,
        border: filled ? null : Border.all(color: _kActionColor),
        borderRadius: BorderRadius.circular(SizeManager.s50),
      ),
      child: CustomText(
        label,
        style: StylesManager.medium(
          fontSize: FontManager.f16,
          color: filled ? Colors.white : _kActionColor,
        ),
        textAlign: TextAlign.center,
      ),
    );

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(SizeManager.s50),
      child: InkWell(
        borderRadius: BorderRadius.circular(SizeManager.s50),
        onTap: onPressed,
        child: child,
      ),
    );
  }
}

class _ReasonInputDialog extends StatefulWidget {
  final String title;
  final String? message;
  final String? hint;
  final String confirmLabel;
  final String cancelLabel;

  const _ReasonInputDialog({
    required this.title,
    required this.confirmLabel,
    required this.cancelLabel,
    this.message,
    this.hint,
  });

  @override
  State<_ReasonInputDialog> createState() => _ReasonInputDialogState();
}

class _ReasonInputDialogState extends State<_ReasonInputDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _AppDialogShell(
      title: widget.title,
      message: widget.message,
      content: TextField(
        key: const Key('app_dialog_reason_field'),
        controller: _controller,
        minLines: 2,
        maxLines: 3,
        maxLength: 255,
        decoration: InputDecoration(
          hintText: widget.hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(SizeManager.s12),
          ),
        ),
      ),
      actions: (ctx) => [
        _PillButton(
          label: widget.cancelLabel,
          filled: false,
          onPressed: () => Navigator.of(ctx).pop(),
        ),
        _PillButton(
          label: widget.confirmLabel,
          filled: true,
          onPressed: () => Navigator.of(ctx).pop(_controller.text.trim()),
        ),
      ],
    );
  }
}
