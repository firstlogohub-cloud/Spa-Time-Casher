// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_requests_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$quickRequestsControllerHash() =>
    r'bd7e4c5c884f3be95eae118c74a94fd79745fdee';

/// Incoming quick requests queue with auto-polling broadcast capability.
///
/// Copied from [QuickRequestsController].
@ProviderFor(QuickRequestsController)
final quickRequestsControllerProvider = AutoDisposeNotifierProvider<
    QuickRequestsController, QuickRequestsState>.internal(
  QuickRequestsController.new,
  name: r'quickRequestsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$quickRequestsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$QuickRequestsController = AutoDisposeNotifier<QuickRequestsState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
