// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_request_pricing_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$quickRequestPricingControllerHash() =>
    r'c5289741538d687872503aa8f09eda90ed28b6f6';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$QuickRequestPricingController
    extends BuildlessAutoDisposeNotifier<QuickRequestPricingState> {
  late final int requestId;

  QuickRequestPricingState build(
    int requestId,
  );
}

/// See also [QuickRequestPricingController].
@ProviderFor(QuickRequestPricingController)
const quickRequestPricingControllerProvider =
    QuickRequestPricingControllerFamily();

/// See also [QuickRequestPricingController].
class QuickRequestPricingControllerFamily
    extends Family<QuickRequestPricingState> {
  /// See also [QuickRequestPricingController].
  const QuickRequestPricingControllerFamily();

  /// See also [QuickRequestPricingController].
  QuickRequestPricingControllerProvider call(
    int requestId,
  ) {
    return QuickRequestPricingControllerProvider(
      requestId,
    );
  }

  @override
  QuickRequestPricingControllerProvider getProviderOverride(
    covariant QuickRequestPricingControllerProvider provider,
  ) {
    return call(
      provider.requestId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'quickRequestPricingControllerProvider';
}

/// See also [QuickRequestPricingController].
class QuickRequestPricingControllerProvider
    extends AutoDisposeNotifierProviderImpl<QuickRequestPricingController,
        QuickRequestPricingState> {
  /// See also [QuickRequestPricingController].
  QuickRequestPricingControllerProvider(
    int requestId,
  ) : this._internal(
          () => QuickRequestPricingController()..requestId = requestId,
          from: quickRequestPricingControllerProvider,
          name: r'quickRequestPricingControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$quickRequestPricingControllerHash,
          dependencies: QuickRequestPricingControllerFamily._dependencies,
          allTransitiveDependencies:
              QuickRequestPricingControllerFamily._allTransitiveDependencies,
          requestId: requestId,
        );

  QuickRequestPricingControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.requestId,
  }) : super.internal();

  final int requestId;

  @override
  QuickRequestPricingState runNotifierBuild(
    covariant QuickRequestPricingController notifier,
  ) {
    return notifier.build(
      requestId,
    );
  }

  @override
  Override overrideWith(QuickRequestPricingController Function() create) {
    return ProviderOverride(
      origin: this,
      override: QuickRequestPricingControllerProvider._internal(
        () => create()..requestId = requestId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        requestId: requestId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<QuickRequestPricingController,
      QuickRequestPricingState> createElement() {
    return _QuickRequestPricingControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is QuickRequestPricingControllerProvider &&
        other.requestId == requestId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, requestId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin QuickRequestPricingControllerRef
    on AutoDisposeNotifierProviderRef<QuickRequestPricingState> {
  /// The parameter `requestId` of this provider.
  int get requestId;
}

class _QuickRequestPricingControllerProviderElement
    extends AutoDisposeNotifierProviderElement<QuickRequestPricingController,
        QuickRequestPricingState> with QuickRequestPricingControllerRef {
  _QuickRequestPricingControllerProviderElement(super.provider);

  @override
  int get requestId =>
      (origin as QuickRequestPricingControllerProvider).requestId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
