// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_data_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockCustomers)
final mockCustomersProvider = MockCustomersProvider._();

final class MockCustomersProvider
    extends
        $FunctionalProvider<
          List<MockCustomer>,
          List<MockCustomer>,
          List<MockCustomer>
        >
    with $Provider<List<MockCustomer>> {
  MockCustomersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockCustomersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockCustomersHash();

  @$internal
  @override
  $ProviderElement<List<MockCustomer>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<MockCustomer> create(Ref ref) {
    return mockCustomers(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MockCustomer> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MockCustomer>>(value),
    );
  }
}

String _$mockCustomersHash() => r'46a8feb3f4c5736d9d34207010872abbb09e8884';

@ProviderFor(mockReservations)
final mockReservationsProvider = MockReservationsProvider._();

final class MockReservationsProvider
    extends
        $FunctionalProvider<
          List<MockReservation>,
          List<MockReservation>,
          List<MockReservation>
        >
    with $Provider<List<MockReservation>> {
  MockReservationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockReservationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockReservationsHash();

  @$internal
  @override
  $ProviderElement<List<MockReservation>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<MockReservation> create(Ref ref) {
    return mockReservations(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MockReservation> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MockReservation>>(value),
    );
  }
}

String _$mockReservationsHash() => r'a5833963c384c2ea29fd68851c42c844a4237340';
