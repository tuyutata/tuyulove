// 定义商家预订报价与订单的传输模型。 / Define transport models for merchant booking quotes and orders.

import 'package:tuyulove/discover/models.dart';

final class MerchantQuote {
  const MerchantQuote({
    required this.quoteId,
    required this.listing,
    required this.quantity,
    required this.amount,
    required this.currency,
    required this.expiresAt,
  });

  final String quoteId;
  final DiscoveryListing listing;
  final int quantity;
  final int amount;
  final String currency;
  final DateTime expiresAt;
}

final class MerchantBooking {
  const MerchantBooking({
    required this.bookingId,
    required this.quoteId,
    required this.status,
    required this.createdAt,
  });

  final String bookingId;
  final String quoteId;
  final String status;
  final DateTime createdAt;
}
