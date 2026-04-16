class BusinessSettingsEntity {
  const BusinessSettingsEntity({
    required this.businessName,
    required this.tagline,
    required this.logoPath,
    required this.address,
    required this.phone,
    required this.email,
    required this.gstin,
    required this.defaultCurrency,
    required this.defaultTaxPercent,
    required this.defaultPaymentTerms,
    required this.bankDetails,
  });

  final String businessName;
  final String tagline;
  final String logoPath;
  final String address;
  final String phone;
  final String email;
  final String gstin;
  final String defaultCurrency;
  final double defaultTaxPercent;
  final String defaultPaymentTerms;
  final String bankDetails;
}
