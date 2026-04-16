class LineItemEntity {
  const LineItemEntity({
    required this.description,
    required this.quantity,
    required this.rate,
    required this.amount,
  });

  final String description;
  final double quantity;
  final double rate;
  final double amount;
}
