import 'package:hive/hive.dart';

import '../../core/constants/app_constants.dart';
import '../../domain/entities/business_settings_entity.dart';

part 'business_settings_model.g.dart';

@HiveType(typeId: 4)
class BusinessSettingsModel extends HiveObject {
  BusinessSettingsModel({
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

  @HiveField(0)
  String businessName;

  @HiveField(1)
  String tagline;

  @HiveField(2)
  String logoPath;

  @HiveField(3)
  String address;

  @HiveField(4)
  String phone;

  @HiveField(5)
  String email;

  @HiveField(6)
  String gstin;

  @HiveField(7)
  String defaultCurrency;

  @HiveField(8)
  double defaultTaxPercent;

  @HiveField(9)
  String defaultPaymentTerms;

  @HiveField(10)
  String bankDetails;

  BusinessSettingsEntity toEntity() {
    return BusinessSettingsEntity(
      businessName: businessName,
      tagline: tagline,
      logoPath: logoPath,
      address: address,
      phone: phone,
      email: email,
      gstin: gstin,
      defaultCurrency: defaultCurrency,
      defaultTaxPercent: defaultTaxPercent,
      defaultPaymentTerms: defaultPaymentTerms,
      bankDetails: bankDetails,
    );
  }

  static BusinessSettingsModel fromEntity(BusinessSettingsEntity entity) {
    return BusinessSettingsModel(
      businessName: entity.businessName,
      tagline: entity.tagline,
      logoPath: entity.logoPath,
      address: entity.address,
      phone: entity.phone,
      email: entity.email,
      gstin: entity.gstin,
      defaultCurrency: entity.defaultCurrency,
      defaultTaxPercent: entity.defaultTaxPercent,
      defaultPaymentTerms: entity.defaultPaymentTerms,
      bankDetails: entity.bankDetails,
    );
  }

  factory BusinessSettingsModel.defaults() {
    return BusinessSettingsModel(
      businessName: 'Your Business',
      tagline: '',
      logoPath: '',
      address: '',
      phone: '',
      email: '',
      gstin: '',
      defaultCurrency: AppConstants.defaultCurrency,
      defaultTaxPercent: AppConstants.defaultTaxPercent,
      defaultPaymentTerms: AppConstants.defaultPaymentTerms,
      bankDetails: '',
    );
  }
}
