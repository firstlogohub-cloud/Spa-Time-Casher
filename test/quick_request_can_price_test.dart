import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/utils/quick_request_formatter.dart';

void main() {
  bool canPrice(QuickRequestModel r) => QuickRequestFormatter.canPrice(r);

  group('fallback without can_price', () {
    test('collecting_offers can be priced', () {
      expect(canPrice(const QuickRequestModel(status: 'collecting_offers')), isTrue);
    });

    test('it is case-insensitive', () {
      expect(canPrice(const QuickRequestModel(status: 'COLLECTING_OFFERS')), isTrue);
    });

    for (final status in ['pending', 'new', 'waiting_price', 'waiting', 'active']) {
      test('$status can still be priced (unchanged)', () {
        expect(canPrice(QuickRequestModel(status: status)), isTrue);
      });
    }

    for (final status in [
      'awaiting_confirmation',
      'confirmed',
      'cancelled',
      'expired',
      'rejected',
      'unknown',
      null,
    ]) {
      test('${status ?? 'null'} cannot be priced', () {
        expect(canPrice(QuickRequestModel(status: status)), isFalse);
      });
    }
  });

  group('server flag and sent offers win over the status', () {
    test('can_price false on collecting_offers is respected', () {
      expect(
        canPrice(const QuickRequestModel(status: 'collecting_offers', canPrice: false)),
        isFalse,
      );
    });

    test('an offer already sent blocks pricing on collecting_offers', () {
      expect(
        canPrice(const QuickRequestModel(
          status: 'collecting_offers',
          myOffer: QuickRequestOfferModel(id: 2, status: 'sent'),
        )),
        isFalse,
      );
    });

    test('can_price true is respected', () {
      expect(
        canPrice(const QuickRequestModel(status: 'collecting_offers', canPrice: true)),
        isTrue,
      );
    });
  });
}
