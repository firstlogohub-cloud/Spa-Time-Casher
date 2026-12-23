import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../app/router/app_route_navigator.dart';
import '../../../../../../app/router/app_routes.dart';
import '../../../../../../core/widget/app_dialog.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../features/quick_request_details/presentation/controllers/quick_request_details_controller.dart';
import '../../features/quick_request_result/presentation/models/quick_request_result.dart';
import '../controllers/quick_requests_controller.dart';

class QuickRequestActions {
  QuickRequestActions._();

  static Future<void> accept(
    BuildContext context,
    WidgetRef ref,
    QuickRequestModel request,
  ) async {
    final response = await ref
        .read(quickRequestsControllerProvider.notifier)
        .acceptRequest(request.id!);
    if (!context.mounted) return;

    if (response == null) {
      _showError(context, ref);
      return;
    }

    _openResult(
      context,
      QuickRequestResult(
        accepted: true,
        message: response.message ?? '',
        request: response.data?.request ?? request,
        previous: request,
        orderId: response.data?.orderId,
      ),
    );
  }

  static Future<void> reject(
    BuildContext context,
    WidgetRef ref,
    QuickRequestModel request,
  ) async {
    final reason = await AppDialog.showReasonInput(
      context: context,
      title: LocaleKeys.confirm.tr(),
      message: LocaleKeys.quick_reject_confirm.tr(),
      hint: LocaleKeys.quick_reject_reason_hint.tr(),
      confirmLabel: LocaleKeys.confirm.tr(),
      cancelLabel: LocaleKeys.cancel.tr(),
    );
    if (reason == null || !context.mounted) return;

    final response = await ref
        .read(quickRequestsControllerProvider.notifier)
        .rejectRequest(request.id!, reason: reason);
    if (!context.mounted) return;

    if (response == null) {
      _showError(context, ref);
      return;
    }

    _openResult(
      context,
      QuickRequestResult(
        accepted: false,
        message: response.message ?? '',
        request: response.data?.request ?? request,
        previous: request,
      ),
    );
  }

  static Future<void> withdraw(
    BuildContext context,
    WidgetRef ref,
    QuickRequestModel request,
  ) async {
    final confirmed = await AppDialog.showConfirm(
      context: context,
      title: LocaleKeys.confirm.tr(),
      message: LocaleKeys.quick_withdraw_confirm.tr(),
      confirmLabel: LocaleKeys.confirm.tr(),
      cancelLabel: LocaleKeys.cancel.tr(),
    );
    if (confirmed != true || !context.mounted) return;

    final id = request.id!;
    final message = await ref
        .read(quickRequestsControllerProvider.notifier)
        .withdrawOffer(id);
    if (!context.mounted) return;
    ref.read(quickRequestDetailsControllerProvider(id).notifier).loadDetails();
    if (message == null) {
      _showError(context, ref);
      return;
    }
    _showDone(context, message, LocaleKeys.quick_offer_withdrawn.tr());
  }

  static Future<void> ignore(
    BuildContext context,
    WidgetRef ref,
    QuickRequestModel request,
  ) async {
    final confirmed = await AppDialog.showConfirm(
      context: context,
      title: LocaleKeys.confirm.tr(),
      message: LocaleKeys.quick_ignore_confirm.tr(),
      confirmLabel: LocaleKeys.confirm.tr(),
      cancelLabel: LocaleKeys.cancel.tr(),
    );
    if (confirmed != true || !context.mounted) return;

    final message = await ref
        .read(quickRequestsControllerProvider.notifier)
        .ignoreRequest(request.id!);
    if (!context.mounted) return;
    if (message == null) {
      _showError(context, ref);
      return;
    }
    await _showDone(context, message, LocaleKeys.quick_request_ignored.tr());
    if (context.mounted) Navigator.of(context).maybePop();
  }

  static Future<void> _showDone(
    BuildContext context,
    String serverMessage,
    String fallback,
  ) =>
      AppDialog.showAlert(
        context: context,
        title: LocaleKeys.success.tr(),
        message: serverMessage.isNotEmpty ? serverMessage : fallback,
        okLabel: LocaleKeys.ok.tr(),
      );

  static void _openResult(BuildContext context, QuickRequestResult result) {
    AppRouterNavigator.pushTo(
      context,
      AppRoutes.quickRequestResult,
      extra: result,
    );
  }

  static void _showError(BuildContext context, WidgetRef ref) {
    final error = ref.read(quickRequestsControllerProvider).actionError;
    if (error == null) return;
    AppDialog.showAlert(
      context: context,
      title: LocaleKeys.error.tr(),
      message: error,
      okLabel: LocaleKeys.ok.tr(),
    );
  }
}
