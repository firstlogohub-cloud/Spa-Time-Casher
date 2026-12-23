import 'package:spatime_cashier/core/utils/display_format.dart';
import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/font_manager.dart';
import '../../../../../../core/constants/size_manager.dart';
import '../../../../../../core/constants/spacing.dart';
import '../../../../../../core/theme/styles_manager.dart';
import '../../../../../../core/widget/custom_elevated_button.dart';
import '../../../../../../core/widget/custom_text.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../controllers/quick_requests_controller.dart';
import '../utils/quick_request_actions.dart';
import '../utils/quick_request_formatter.dart';
import 'quick_request_common.dart';

class QuickRequestCard extends ConsumerStatefulWidget {
  final QuickRequestModel request;
  final VoidCallback onTap;

  const QuickRequestCard({
    super.key,
    required this.request,
    required this.onTap,
  });

  @override
  ConsumerState<QuickRequestCard> createState() => _QuickRequestCardState();
}

class _QuickRequestCardState extends ConsumerState<QuickRequestCard> {
  Timer? _timer;
  DateTime? _deadline;
  int _remainingSeconds = 0;

  @override
  void initState() {
    super.initState();
    _initDeadline();
    _startTimer();
  }

  @override
  void didUpdateWidget(covariant QuickRequestCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.request.id != widget.request.id ||
        oldWidget.request.secondsLeft != widget.request.secondsLeft) {
      _initDeadline();
      _startTimer();
    }
  }

  void _initDeadline() {
    final secondsLeft = widget.request.secondsLeft;
    _deadline = secondsLeft == null
        ? null
        : DateTime.now().add(Duration(seconds: secondsLeft < 0 ? 0 : secondsLeft));
    _updateRemaining();
  }

  void _updateRemaining() {
    final deadline = _deadline;
    if (deadline == null) {
      _remainingSeconds = 0;
      return;
    }
    final diff = deadline.difference(DateTime.now()).inSeconds;
    _remainingSeconds = diff > 0 ? diff : 0;
  }

  void _startTimer() {
    _timer?.cancel();
    _updateRemaining();
    if (_remainingSeconds > 0) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }
        setState(() {
          _updateRemaining();
        });
        if (_remainingSeconds <= 0) {
          timer.cancel();
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final chip = QuickRequestFormatter.chip(widget.request);
    final offerSent = QuickRequestFormatter.isOfferSent(widget.request);

    final offerPrice = widget.request.myOffer?.price;
    final offerPriceLabel = offerPrice == null
        ? null
        : QuickRequestFormatter.money(
            offerPrice,
            QuickRequestFormatter.currency(widget.request.pricing?.currency),
          );

    final offersCount = widget.request.offersCount;
    final meta = [
      QuickRequestFormatter.distance(widget.request.distanceKm),
      if (offersCount != null)
        pluralText('quick_offers', offersCount),
    ].join(' · ');
    final subtitle = [
      QuickRequestFormatter.window(context, widget.request),
      if ((widget.request.neighborhood ?? '').trim().isNotEmpty)
        widget.request.neighborhood!.trim(),
    ].join(' · ');

    final timerColor = _remainingSeconds > 10
        ? AppColors.darkYellow
        : (_remainingSeconds > 0 ? AppColors.redColor : AppColors.gray70);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(SizeManager.s16),
        onTap: widget.onTap,
        child: QuickCard(
          borderColor: offerSent ? AppColors.primaryColor : null,
          padding: EdgeInsets.symmetric(
              horizontal: Sizes.size14.w, vertical: Sizes.size14.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          QuickRequestFormatter.serviceTitle(context, widget.request),
                          style: StylesManager.bold(fontSize: FontManager.f15),
                        ),
                        Sizes.size4.h.verticalSpace,
                        CustomText(
                          subtitle,
                          style: StylesManager.regular(
                              fontSize: FontManager.f12, color: AppColors.gray70),
                        ),
                      ],
                    ),
                  ),
                  Sizes.size8.w.horizontalSpace,
                  QuickChip(
                    label: chip.label,
                    color: chip.color,
                    background: chip.background,
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: Sizes.size10.h),
                child: Divider(height: Sizes.size1, color: AppColors.edGrayColor),
              ),
              Row(
                children: [
                  // distance · offers count
                  Expanded(
                    child: CustomText(
                      meta,
                      style: StylesManager.regular(
                          fontSize: FontManager.f12, color: AppColors.gray70),
                    ),
                  ),
                  Sizes.size8.w.horizontalSpace,
                  // Offer price badge — only when an offer has been sent
                  if (offerPriceLabel != null) ...[
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: Sizes.size8.w, vertical: Sizes.size4.h),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor.withValues(alpha: 0.10),
                        borderRadius:
                            BorderRadius.circular(SizeManager.s20),
                      ),
                      child: CustomText(
                        offerPriceLabel,
                        style: StylesManager.bold(
                            fontSize: FontManager.f12,
                            color: AppColors.primaryColor),
                      ),
                    ),
                    Sizes.size8.w.horizontalSpace,
                  ],
                  if (_deadline != null)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        size: Sizes.size14.sp,
                        color: timerColor,
                      ),
                      Sizes.size4.w.horizontalSpace,
                      CustomText(
                        _formatDuration(_remainingSeconds),
                        style: StylesManager.bold(
                          fontSize: FontManager.f12,
                          color: timerColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (QuickRequestFormatter.canConfirm(widget.request)) ...[
                Sizes.size10.h.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: CustomElevatedButton(
                        height: Sizes.size36.h,
                        fontSize: FontManager.f12,
                        title: LocaleKeys.accept.tr(),
                        backgroundColor: AppColors.green,
                        borderSideColor: AppColors.green,
                        isLoading: widget.request.id != null &&
                            ref.watch(quickRequestsControllerProvider
                                    .select((s) => s.acceptingRequestId)) ==
                                widget.request.id,
                        onPress: () {
                          if (widget.request.id != null) {
                            QuickRequestActions.accept(
                                context, ref, widget.request);
                          }
                        },
                      ),
                    ),
                    Sizes.size10.w.horizontalSpace,
                    Expanded(
                      child: CustomElevatedButton(
                        height: Sizes.size36.h,
                        fontSize: FontManager.f12,
                        title: LocaleKeys.reject.tr(),
                        backgroundColor: AppColors.redColor,
                        borderSideColor: AppColors.redColor,
                        isLoading: widget.request.id != null &&
                            ref.watch(quickRequestsControllerProvider
                                    .select((s) => s.rejectingRequestId)) ==
                                widget.request.id,
                        onPress: () {
                          if (widget.request.id != null) {
                            QuickRequestActions.reject(
                                context, ref, widget.request);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );

  }
}