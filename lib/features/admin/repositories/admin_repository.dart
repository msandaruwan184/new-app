import '../../orders/models/order_model.dart';
import '../models/sales_summary.dart';

class AdminRepository {
  SalesSummary computeSummary(List<OrderModel> orders) {
    final paidOrders = orders.where((order) => order.paymentStatus == 'paid');
    double totalSales = 0;
    final categorySales = <String, double>{};
    final salesOverTime = <DateTime, double>{};

    for (final order in paidOrders) {
      totalSales += order.total;
      final dateKey = DateTime(order.createdAt.year, order.createdAt.month, order.createdAt.day);
      salesOverTime.update(dateKey, (value) => value + order.total,
          ifAbsent: () => order.total);
      for (final item in order.items) {
        categorySales.update(item.productId, (value) => value + item.unitPrice * item.qty,
            ifAbsent: () => item.unitPrice * item.qty);
      }
    }

    return SalesSummary(
      totalSales: totalSales,
      categorySales: categorySales,
      salesOverTime: salesOverTime,
    );
  }
}
