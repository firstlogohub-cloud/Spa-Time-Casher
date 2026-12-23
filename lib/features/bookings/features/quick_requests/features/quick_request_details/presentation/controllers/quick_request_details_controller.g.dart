// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_request_details_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$quickRequestDetailsControllerHash() =>
    r'7136591965ee734826de45ee6ea14ab8471c5e8c';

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

abstract class _$QuickRequestDetailsController
    extends BuildlessAutoDisposeNotifier<QuickRequestDetailsState> {
  late final int requestId;

  QuickRequestDetailsState build(
    int requestId,
  );
}

/// See also [QuickRequestDetailsController].
@ProviderFor(QuickRequestDetailsController)
const quickRequestDetailsControllerProvider =
    QuickRequestDetailsControllerFamily();

/// See also [QuickRequestDetailsController].
class QuickRequestDetailsControllerFamily
    extends Family<QuickRequestDetailsState> {
  /// See also [QuickRequestDetailsController].
  const QuickRequestDetailsControllerFamily();

  /// See also [QuickRequestDetailsController].
  QuickRequestDetailsControllerProvider call(
    int requestId,
  ) {
    return QuickRequestDetailsControllerProvider(
      requestId,
    );
  }

  @override
  QuickRequestDetailsControllerProvider getProviderOverride(
    covariant QuickRequestDetailsControllerProvider provider,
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
  String? get name => r'quickRequestDetailsControllerProvider';
}

/// See also [QuickRequestDetailsController].
class QuickRequestDetailsControllerProvider
    extends AutoDisposeNotifierProviderImpl<QuickRequestDetailsController,
        QuickRequestDetailsState> {
  /// See also [QuickRequestDetailsController].
  QuickRequestDetailsControllerProvider(
    int requestId,
  ) : this._internal(
          () => QuickRequestDetailsController()..requestId = requestId,
          from: quickRequestDetailsControllerProvider,
          name: r'quickRequestDetailsControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$quickRequestDetailsControllerHash,
          dependencies: QuickRequestDetailsControllerFamily._dependencies,
          allTransitiveDependencies:
              QuickRequestDetailsControllerFamily._allTransitiveDependencies,
          requestId: requestId,
        );

  QuickRequestDetailsControllerProvider._internal(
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
  QuickRequestDetailsState runNotifierBuild(
    covariant QuickRequestDetailsController notifier,
  ) {
    return notifier.build(
      requestId,
    );
  }

  @override
  Override overrideWith(QuickRequestDetailsController Function() create) {
    return ProviderOverride(
      origin: this,
      override: QuickRequestDetailsControllerProvider._internal(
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
  AutoDisposeNotifierProviderElement<QuickRequestDetailsController,
      QuickRequestDetailsState> createElement() {
    return _QuickRequestDetailsControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is QuickRequestDetailsControllerProvider &&
        other.requestId == requestId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, requestId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin QuickRequestDetailsControllerRef
    on AutoDisposeNotifierProviderRef<QuickRequestDetailsState> {
  /// The parameter `requestId` of this provider.
  int get requestId;
}

class _QuickRequestDetailsControllerProviderElement
    extends AutoDisposeNotifierProviderElement<QuickRequestDetailsController,
        QuickRequestDetailsState> with QuickRequestDetailsControllerRef {
  _QuickRequestDetailsControllerProviderElement(super.provider);

  @override
  int get requestId =>
      (origin as QuickRequestDetailsControllerProvider).requestId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
