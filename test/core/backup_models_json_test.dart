import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:vlasne/core/models/models.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';

void main() {
  group('JSON contract round-trip', () {
    test('VlasneBackupEnvelope round-trips spec payload with exact Decimal and enums', () {
      const sampleJson = '''
{
  "schemaVersion": 1,
  "exportedAt": "2026-12-09T10:30:00.000Z",
  "activeDeviceId": "7b9a4c2e-5f1d-4e8a-9c3b-2a1d8e4f6b01",
  "checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
  "data": {
    "settings": {
      "baseCurrency": "UAH",
      "locale": "uk",
      "fxRateSource": "nbu",
      "updatedAt": "2026-12-09T09:00:00.000Z"
    },
    "accounts": [
      {
        "id": "11111111-1111-4111-8111-111111111111",
        "name": "Monobank Чорна",
        "accountType": "debit_card",
        "currencyCode": "UAH",
        "balance": "45200.50",
        "includeInNetWorth": true,
        "isArchived": false,
        "sortOrder": 0,
        "createdAt": "2026-11-01T08:00:00.000Z",
        "updatedAt": "2026-12-09T10:15:00.000Z"
      }
    ],
    "transactions": [
      {
        "id": "33333333-3333-4333-8333-333333333331",
        "accountId": "11111111-1111-4111-8111-111111111111",
        "type": "transfer_out",
        "amount": "8300.00",
        "signedDelta": "-8300.00",
        "currencyCode": "UAH",
        "fxRateSnapshot": "1.0000",
        "baseCurrencyCode": "UAH",
        "categoryKey": "transfer",
        "transferGroupId": "44444444-4444-4444-8444-444444444444",
        "linkedTransactionId": "33333333-3333-4333-8333-333333333332",
        "counterpartyAccountId": "22222222-2222-4222-8222-222222222222",
        "feeAmount": "0.00",
        "cashFlowEventId": null,
        "note": "Купівля USD",
        "occurredAt": "2026-12-08T14:20:00.000Z",
        "createdAt": "2026-12-08T14:20:00.000Z",
        "updatedAt": "2026-12-08T14:20:00.000Z"
      }
    ],
    "deposits": [
      {
        "id": "55555555-5555-4555-8555-555555555555",
        "name": "ПриватБанк Стандарт 6 міс",
        "principalAmount": "100000.00",
        "currencyCode": "UAH",
        "annualRate": "14.00",
        "startDate": "2026-09-01",
        "endDate": "2027-03-01",
        "payoutType": "monthly_to_account",
        "taxMode": "bank_tax_agent",
        "taxRate": "23.00",
        "status": "active",
        "targetAccountId": "11111111-1111-4111-8111-111111111111",
        "closedAt": null,
        "includeInNetWorth": true,
        "createdAt": "2026-09-01T10:00:00.000Z",
        "updatedAt": "2026-09-01T10:00:00.000Z"
      }
    ],
    "loans": [
      {
        "id": "66666666-6666-4666-8666-666666666666",
        "name": "Оплата частинами Ноутбук",
        "initialAmount": "36000.00",
        "currentDebt": "24000.00",
        "currencyCode": "UAH",
        "startDate": "2026-08-15",
        "estimatedEndDate": "2027-08-15",
        "monthlyPayment": "3000.00",
        "paymentDay": 15,
        "status": "active",
        "includeInNetWorth": true,
        "createdAt": "2026-08-15T12:00:00.000Z",
        "updatedAt": "2026-11-15T12:00:00.000Z"
      }
    ],
    "ovdpPositions": [
      {
        "id": "77777777-7777-4777-8777-777777777777",
        "isin": "UA4000227193",
        "title": "ОВДП UA4000227193",
        "currencyCode": "UAH",
        "nominalPerUnit": "1000.00",
        "quantity": 50,
        "purchasePricePerUnit": "1012.40",
        "purchaseDate": "2026-10-10",
        "couponRate": "16.80",
        "maturityDate": "2027-05-12",
        "couponSchedule": [
          {
            "date": "2027-05-12",
            "amountPerUnit": "84.00"
          }
        ],
        "includeInNetWorth": true,
        "createdAt": "2026-10-10T11:00:00.000Z",
        "updatedAt": "2026-10-10T11:00:00.000Z"
      }
    ],
    "investmentPositions": [
      {
        "id": "99999999-9999-4999-8999-999999999999",
        "assetType": "crypto",
        "ticker": "BTC",
        "externalId": "bitcoin",
        "name": "Bitcoin",
        "quoteCurrency": "USD",
        "quantity": "0.00000001",
        "averageBuyPrice": "82000.00",
        "manualCurrentPrice": null,
        "isManualPricing": false,
        "includeInNetWorth": true,
        "createdAt": "2026-09-20T18:00:00.000Z",
        "updatedAt": "2026-09-20T18:00:00.000Z"
      }
    ],
    "cashFlowEvents": [
      {
        "id": "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa",
        "title": "Купон ОВДП UA4000227193",
        "type": "income",
        "amount": "4200.00",
        "currencyCode": "UAH",
        "scheduledDate": "2027-05-12",
        "recurrence": "once",
        "status": "planned",
        "sourceType": "ovdp_coupon",
        "sourceEntityId": "77777777-7777-4777-8777-777777777777",
        "targetAccountId": "11111111-1111-4111-8111-111111111111",
        "referenceTaxAmount": null,
        "actualAmount": null,
        "actualDate": null,
        "actualAccountId": null,
        "linkedTransactionId": null,
        "note": null,
        "createdAt": "2026-10-10T11:00:00.000Z",
        "updatedAt": "2026-10-10T11:00:00.000Z"
      }
    ]
  }
}
''';

      final decodedMap = jsonDecode(sampleJson) as Map<String, dynamic>;
      final envelope = VlasneBackupEnvelope.fromJson(decodedMap);

      expect(envelope.schemaVersion, equals(1));
      expect(envelope.data.settings.baseCurrency, equals(BaseCurrency.uah));
      expect(envelope.data.settings.locale, equals(AppLocale.uk));
      expect(envelope.data.settings.showWelcomeModal, isTrue);
      expect(envelope.data.accounts.single.balance, equals(DecimalUtils.parse('45200.5')));
      expect(envelope.data.transactions.single.type, equals(TransactionType.transferOut));
      expect(envelope.data.deposits.single.payoutType, equals(DepositPayoutType.monthlyToAccount));
      expect(envelope.data.loans.single.paymentDay, equals(15));
      expect(envelope.data.ovdpPositions.single.couponSchedule.single.amountPerUnit, equals(DecimalUtils.parse('84')));
      expect(
        envelope.data.investmentPositions.single.quantity,
        equals(DecimalUtils.parse('0.00000001')),
      );
      expect(
        envelope.data.cashFlowEvents.single.sourceType,
        equals(CashFlowSourceType.ovdpCoupon),
      );

      // Re-serialize and verify explicitToJson produces pure JSON structures.
      final encodedJson = envelope.toJson();
      final encodedData = encodedJson['data'] as Map<String, dynamic>;
      final encodedInvestments = encodedData['investmentPositions'] as List<dynamic>;
      final encodedBtc = encodedInvestments.single as Map<String, dynamic>;

      expect(encodedBtc['quantity'], equals('0.00000001'));
      expect(encodedBtc['assetType'], equals('crypto'));

      final reparsed = VlasneBackupEnvelope.fromJson(
        jsonDecode(jsonEncode(encodedJson)) as Map<String, dynamic>,
      );
      expect(reparsed, equals(envelope));
    });

    test('local cache models round-trip through JSON', () {
      final now = DateTime.utc(2026, 12, 10, 12, 0);

      final fx = FxRateCacheModel(
        id: 'nbu:USD:UAH',
        source: FxRateSource.nbu,
        baseCurrency: 'USD',
        quoteCurrency: 'UAH',
        officialRate: DecimalUtils.parse('41.5234'),
        lastUpdatedAt: now,
      );
      final depo = DepoSecurityCacheModel(
        isin: 'UA4000227193',
        isinSuffix6: '227193',
        isinSuffix4: '7193',
        issuerName: 'Міністерство фінансів України',
        currencyCode: 'UAH',
        nominal: DecimalUtils.parse('1000.00'),
        couponRate: DecimalUtils.parse('16.80'),
        maturityDate: '2027-05-12',
        coupons: [
          OvdpCouponItem(
            date: '2027-05-12',
            amountPerUnit: DecimalUtils.parse('84.00'),
          ),
        ],
        lastUpdatedAt: now,
      );
      final quote = MarketQuoteCacheModel(
        symbolKey: 'foreign_stock:VOO',
        assetType: InvestmentAssetType.foreignStock,
        ticker: 'VOO',
        quoteCurrency: 'USD',
        price: DecimalUtils.parse('512.45'),
        provider: 'yahoo_finance',
        lastUpdatedAt: now,
      );

      expect(FxRateCacheModel.fromJson(fx.toJson()), equals(fx));
      expect(DepoSecurityCacheModel.fromJson(depo.toJson()), equals(depo));
      expect(MarketQuoteCacheModel.fromJson(quote.toJson()), equals(quote));
    });
  });
}
