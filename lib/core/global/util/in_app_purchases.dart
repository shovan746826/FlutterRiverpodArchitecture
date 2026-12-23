import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// Create once, keep it while purchases can arrive, and call [dispose] when the
/// owner goes away.
class InAppPurchases {
  InAppPurchases({
    required this.purchaseCompleteFunction,
    required this.onMessage,
  }) {
    _subscription = _iap.purchaseStream.listen(_handlePurchaseUpdates);
  }

  final InAppPurchase _iap = InAppPurchase.instance;
  late final StreamSubscription<List<PurchaseDetails>> _subscription;

  /// Verifies the purchase on the backend and returns true once delivered.
  final Future<bool> Function(PurchaseDetails purchaseDetails)
  purchaseCompleteFunction;

  /// Receives short texts to show to the user.
  final void Function(String message) onMessage;

  void dispose() => _subscription.cancel();

  Future<void> initializeInAppPurchases({
    required Set<String> productIds,
  }) async {
    if (!await _iap.isAvailable()) {
      onMessage('In-App Purchase not available.');
      return;
    }

    final response = await _iap.queryProductDetails(productIds);
    if (response.error != null || response.productDetails.isEmpty) {
      debugPrint(
        'Products not loaded: ${response.error?.message}, '
        'not found: ${response.notFoundIDs}',
      );
      onMessage('Failed to load products.');
      return;
    }

    await buyProduct(response.productDetails.first);
  }

  Future<void> buyProduct(ProductDetails product) async {
    final purchaseParam = PurchaseParam(productDetails: product);
    if (product.id.contains('sub')) {
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);
    } else {
      await _iap.buyConsumable(purchaseParam: purchaseParam);
    }
  }

  Future<void> _handlePurchaseUpdates(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          continue;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          // Left uncompleted on failure so the store delivers it again.
          if (!await purchaseCompleteFunction(purchase)) continue;
          onMessage('Purchase successful!');
        case PurchaseStatus.error:
          onMessage(
            'Purchase failed: ${purchase.error?.message ?? 'Unknown error'}',
          );
        case PurchaseStatus.canceled:
          break;
      }
      if (purchase.pendingCompletePurchase) {
        await _iap.completePurchase(purchase);
      }
    }
  }
}
