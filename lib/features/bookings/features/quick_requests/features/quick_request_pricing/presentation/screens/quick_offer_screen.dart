// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../../../../../app/router/app_route_navigator.dart';
// import '../../../../../../../../core/constants/app_colors.dart';
// import '../../../../../../../../core/constants/enums.dart';
// import '../../../../../../../../core/constants/font_manager.dart';
// import '../../../../../../../../core/constants/size_manager.dart';
// import '../../../../../../../../core/constants/spacing.dart';
// import '../../../../../../../../core/theme/styles_manager.dart';
// import '../../../../../../../../core/widget/app_dialog.dart';
// import '../../../../../../../../core/widget/custom_app_bar.dart';
// import '../../../../../../../../core/widget/custom_elevated_button.dart';
// import '../../../../../../../../core/widget/custom_empty_view.dart';
// import '../../../../../../../../core/widget/custom_error_view.dart';
// import '../../../../../../../../core/widget/custom_text.dart';
// import '../../../../../../../../generated/locale_keys.g.dart';
// import '../../../quick_request_details/presentation/controllers/quick_request_details_controller.dart';
// import '../../../../presentation/utils/quick_request_formatter.dart';
// import '../../../../presentation/widgets/quick_request_common.dart';
// import '../widgets/quick_specialist_tile.dart';
//
// class QuickOfferScreen extends ConsumerStatefulWidget {
//   final int requestId;
//
//   const QuickOfferScreen({super.key, required this.requestId});
//
//   @override
//   ConsumerState<QuickOfferScreen> createState() => _QuickOfferScreenState();
// }
//
// class _QuickOfferScreenState extends ConsumerState<QuickOfferScreen> {
//   late final TextEditingController _priceController;
//   bool _expired = false;
//
//   QuickRequestDetailsControllerProvider get _provider =>
//       quickRequestDetailsControllerProvider(widget.requestId);
//
//   @override
//   void initState() {
//     super.initState();
//     final state = ref.read(_provider);
//     _priceController = TextEditingController(text: state.price);
//     final deadline = state.deadline;
//     _expired = deadline != null && !deadline.isAfter(DateTime.now());
//     Future.microtask(ref.read(_provider.notifier).loadSpecialists);
//   }
//
//   @override
//   void dispose() {
//     _priceController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(_provider);
//     final request = state.request;
//
//     return Scaffold(
//       backgroundColor: AppColors.edGrayColor,
//       appBar: CustomAppBar(
//         title: LocaleKeys.quick_your_offer.tr(),
//         leading: const BackButton(),
//         actions: [
//           Padding(
//             padding: EdgeInsetsDirectional.only(end: Sizes.size16.w),
//             child: QuickCountdown(
//               deadline: state.deadline,
//               color: AppColors.darkYellow,
//               onExpired: () => setState(() => _expired = true),
//             ),
//           ),
//         ],
//       ),
//       body: GestureDetector(
//         onTap: () => FocusScope.of(context).unfocus(),
//         child: ListView(
//           padding: EdgeInsets.fromLTRB(
//               Sizes.size16.w, Sizes.size8.h, Sizes.size16.w, Sizes.size24.h),
//           children: [
//             if (request != null)
//               CustomText(
//                 '${QuickRequestFormatter.serviceTitle(request)} · ${QuickRequestFormatter.window(context, request)}',
//                 textAlign: TextAlign.center,
//                 style: StylesManager.regular(
//                     fontSize: FontManager.f13, color: AppColors.gray70),
//               ),
//             Sizes.size14.h.verticalSpace,
//             _priceCard(),
//             Sizes.size20.h.verticalSpace,
//             CustomText(
//               LocaleKeys.quick_assign_specialist.tr(),
//               style: StylesManager.bold(
//                   fontSize: FontManager.f13, color: AppColors.gray70),
//             ),
//             Sizes.size10.h.verticalSpace,
//             _specialists(state),
//           ],
//         ),
//       ),
//       bottomNavigationBar: QuickBottomActions(children: [
//         CustomElevatedButton(
//           height: Sizes.size48.h,
//           title: _sendLabel(state),
//           backgroundColor: _canSend(state) ? AppColors.primaryColor : AppColors.c1Color,
//           borderSideColor: _canSend(state) ? AppColors.primaryColor : AppColors.c1Color,
//           isLoading: state.runningAction == QuickRequestAction.sendOffer,
//           onPress: _canSend(state) ? _send : null,
//         ),
//       ]),
//     );
//   }
//
//   Widget _priceCard() {
//     return QuickCard(
//       padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size20.h),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CustomText(
//             LocaleKeys.quick_enter_price.tr(),
//             style: StylesManager.bold(fontSize: FontManager.f13, color: AppColors.gray70),
//           ),
//           Sizes.size8.h.verticalSpace,
//           Row(
//             children: [
//               Expanded(
//                 child: TextField(
//                   controller: _priceController,
//                   keyboardType: TextInputType.number,
//                   textAlign: TextAlign.center,
//                   cursorColor: AppColors.primaryColor,
//                   inputFormatters: [
//                     FilteringTextInputFormatter.digitsOnly,
//                     LengthLimitingTextInputFormatter(5),
//                   ],
//                   onChanged: ref.read(_provider.notifier).onPriceChanged,
//                   style: StylesManager.bold(
//                       fontSize: FontManager.f28, color: AppColors.primaryColor),
//                   decoration: InputDecoration(
//                     hintText: '0',
//                     hintStyle: StylesManager.bold(
//                         fontSize: FontManager.f28, color: AppColors.c1Color),
//                     enabledBorder: UnderlineInputBorder(
//                       borderSide: BorderSide(color: AppColors.d6gray, width: Sizes.size2),
//                     ),
//                     focusedBorder: UnderlineInputBorder(
//                       borderSide:
//                           BorderSide(color: AppColors.primaryColor, width: Sizes.size2),
//                     ),
//                   ),
//                 ),
//               ),
//               Sizes.size10.w.horizontalSpace,
//               CustomText(
//                 LocaleKeys.sar.tr(),
//                 style: StylesManager.bold(fontSize: FontManager.f16, color: AppColors.gray70),
//               ),
//             ],
//           ),
//           Sizes.size12.h.verticalSpace,
//           Center(
//             child: CustomText(
//               LocaleKeys.quick_price_hint.tr(),
//               textAlign: TextAlign.center,
//               maxLines: 2,
//               style: StylesManager.regular(fontSize: FontManager.f12, color: AppColors.gray70),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _specialists(QuickRequestDetailsState state) {
//     final notifier = ref.read(_provider.notifier);
//
//     if (state.specialistsStatus == NetworkState.error) {
//       return CustomErrorView(
//         message: state.specialistsError,
//         onRetry: notifier.loadSpecialists,
//       );
//     }
//     if (state.specialistsStatus != NetworkState.success) {
//       return Padding(
//         padding: EdgeInsets.all(SizeManager.s24),
//         child: Center(
//           child: CircularProgressIndicator(color: AppColors.primaryColor),
//         ),
//       );
//     }
//     if (state.specialists.isEmpty) {
//       return Padding(
//         padding: EdgeInsets.symmetric(vertical: Sizes.size24.h),
//         child: CustomEmptyView(
//           icon: Icons.person_off_outlined,
//           message: LocaleKeys.quick_no_specialists.tr(),
//         ),
//       );
//     }
//
//     return Column(
//       children: [
//         for (final specialist in state.specialists)
//           Padding(
//             padding: EdgeInsets.only(bottom: Sizes.size10.h),
//             child: QuickSpecialistTile(
//               specialist: specialist,
//               isOpen: specialist.id != null &&
//                   state.selectedSpecialistId == specialist.id,
//               selectedSlot: state.selectedSlot,
//               onTap: () {
//                 if (specialist.id != null) notifier.toggleSpecialist(specialist.id!);
//               },
//               onSlotSelected: (slot) {
//                 if (specialist.id != null) notifier.selectSlot(specialist.id!, slot);
//               },
//             ),
//           ),
//       ],
//     );
//   }
//
//   bool _canSend(QuickRequestDetailsState state) =>
//       !_expired && state.isReadyToSend && !state.isBusy;
//
//   String _sendLabel(QuickRequestDetailsState state) {
//     if (_expired) return LocaleKeys.quick_pricing_closed.tr();
//     if (state.parsedPrice == null) return LocaleKeys.quick_write_price_first.tr();
//     if (state.selectedSpecialistId == null) return LocaleKeys.quick_choose_specialist.tr();
//     if (state.selectedSlot == null) return LocaleKeys.quick_choose_slot.tr();
//     return LocaleKeys.quick_send_offer.tr();
//   }
//
//   Future<void> _send() async {
//     FocusScope.of(context).unfocus();
//     final message = await ref.read(_provider.notifier).sendOffer();
//     if (!mounted) return;
//
//     if (message != null) {
//       await AppDialog.showAlert(
//         context: context,
//         title: LocaleKeys.success.tr(),
//         message: message.isNotEmpty ? message : LocaleKeys.quick_offer_sent_success.tr(),
//         okLabel: LocaleKeys.ok.tr(),
//       );
//       if (mounted) AppRouterNavigator.pop(context);
//     } else {
//       AppDialog.showAlert(
//         context: context,
//         title: LocaleKeys.error.tr(),
//         message: ref.read(_provider).actionError,
//         okLabel: LocaleKeys.ok.tr(),
//       );
//     }
//   }
// }
