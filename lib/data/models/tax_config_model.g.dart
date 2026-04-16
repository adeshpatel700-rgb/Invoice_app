// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tax_config_model.dart';

class TaxConfigModelAdapter extends TypeAdapter<TaxConfigModel> {
  @override
  final int typeId = 5;

  @override
  TaxConfigModel read(BinaryReader reader) {
    final int numOfFields = reader.readByte();
    final Map<int, dynamic> fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TaxConfigModel(
      slabs: (fields[0] as List).cast<double>(),
      isInterstate: fields[1] as bool,
      selectedTaxPercent: fields[2] as double,
    );
  }

  @override
  void write(BinaryWriter writer, TaxConfigModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.slabs)
      ..writeByte(1)
      ..write(obj.isInterstate)
      ..writeByte(2)
      ..write(obj.selectedTaxPercent);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaxConfigModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
