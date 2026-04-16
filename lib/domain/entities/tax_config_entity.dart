class TaxConfigEntity {
  const TaxConfigEntity({
    required this.slabs,
    required this.isInterstate,
    required this.selectedTaxPercent,
  });

  final List<double> slabs;
  final bool isInterstate;
  final double selectedTaxPercent;
}
