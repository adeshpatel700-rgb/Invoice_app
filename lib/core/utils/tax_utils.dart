class TaxUtils {
  TaxUtils._();

  static double subtotalFromItems(Iterable<double> itemAmounts) {
    return itemAmounts.fold(0, (double sum, double item) => sum + item);
  }

  static double discountAmount(double subtotal, double discountPercent) {
    return subtotal * (discountPercent / 100);
  }

  static double taxableAmount(double subtotal, double discountPercent) {
    return subtotal - discountAmount(subtotal, discountPercent);
  }

  static double taxAmount(double taxableAmount, double taxPercent) {
    return taxableAmount * (taxPercent / 100);
  }

  static double total(
    double subtotal,
    double discountPercent,
    double taxPercent,
  ) {
    final double taxable = taxableAmount(subtotal, discountPercent);
    return taxable + taxAmount(taxable, taxPercent);
  }
}
