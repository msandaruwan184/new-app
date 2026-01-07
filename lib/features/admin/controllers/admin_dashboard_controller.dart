import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../orders/controllers/orders_controller.dart';
import '../models/sales_summary.dart';
import '../repositories/admin_repository.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository();
});

final adminDashboardProvider = Provider<AsyncValue<SalesSummary>>((ref) {
  final ordersAsync = ref.watch(allOrdersProvider);
  return ordersAsync.when(
    data: (orders) {
      final summary = ref.read(adminRepositoryProvider).computeSummary(orders);
      return AsyncValue.data(summary);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});
