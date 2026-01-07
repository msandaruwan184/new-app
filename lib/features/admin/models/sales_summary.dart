class SalesSummary {
  const SalesSummary({
    required this.totalSales,
    required this.categorySales,
    required this.salesOverTime,
  });

  final double totalSales;
  final Map<String, double> categorySales;
  final Map<DateTime, double> salesOverTime;
}
