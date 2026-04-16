// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_settings_model.dart';

class BusinessSettingsModelAdapter extends TypeAdapter<BusinessSettingsModel> {
  @override
  final int typeId = 4;

  @override
  BusinessSettingsModel read(BinaryReader reader) {
    final int numOfFields = reader.readByte();
    final Map<int, dynamic> fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BusinessSettingsModel(
      businessName: fields[0] as String,
      tagline: fields[1] as String,
      logoPath: fields[2] as String,
      address: fields[3] as String,
      phone: fields[4] as String,
      email: fields[5] as String,
      gstin: fields[6] as String,
      defaultCurrency: fields[7] as String,
      defaultTaxPercent: fields[8] as double,
      defaultPaymentTerms: fields[9] as String,
      bankDetails: fields[10] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BusinessSettingsModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.businessName)
      ..writeByte(1)
      ..write(obj.tagline)
      ..writeByte(2)
      ..write(obj.logoPath)
      ..writeByte(3)
      ..write(obj.address)
      ..writeByte(4)
      ..write(obj.phone)
      ..writeByte(5)
      ..write(obj.email)
      ..writeByte(6)
      ..write(obj.gstin)
      ..writeByte(7)
      ..write(obj.defaultCurrency)
      ..writeByte(8)
      ..write(obj.defaultTaxPercent)
      ..writeByte(9)
      ..write(obj.defaultPaymentTerms)
      ..writeByte(10)
      ..write(obj.bankDetails);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BusinessSettingsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
