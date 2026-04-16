// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_model.dart';

class InvoiceStatusModelAdapter extends TypeAdapter<InvoiceStatusModel> {
  @override
  final int typeId = 3;

  @override
  InvoiceStatusModel read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return InvoiceStatusModel.draft;
      case 1:
        return InvoiceStatusModel.unpaid;
      case 2:
        return InvoiceStatusModel.paid;
      default:
        return InvoiceStatusModel.draft;
    }
  }

  @override
  void write(BinaryWriter writer, InvoiceStatusModel obj) {
    switch (obj) {
      case InvoiceStatusModel.draft:
        writer.writeByte(0);
      case InvoiceStatusModel.unpaid:
        writer.writeByte(1);
      case InvoiceStatusModel.paid:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InvoiceStatusModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class InvoiceModelAdapter extends TypeAdapter<InvoiceModel> {
  @override
  final int typeId = 2;

  @override
  InvoiceModel read(BinaryReader reader) {
    final int numOfFields = reader.readByte();
    final Map<int, dynamic> fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InvoiceModel(
      id: fields[0] as String,
      invoiceNumber: fields[1] as String,
      clientId: fields[2] as String,
      clientSnapshot: (fields[3] as Map).map(
        (dynamic key, dynamic value) =>
            MapEntry(key as String, value as String),
      ),
      items: (fields[4] as List).cast<LineItemModel>(),
      subtotal: fields[5] as double,
      discountPercent: fields[6] as double,
      taxPercent: fields[7] as double,
      taxAmount: fields[8] as double,
      total: fields[9] as double,
      status: fields[10] as InvoiceStatusModel,
      issuedDate: fields[11] as DateTime,
      dueDate: fields[12] as DateTime,
      notes: fields[13] as String,
      currency: fields[14] as String,
      isInterstate: fields[15] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, InvoiceModel obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.invoiceNumber)
      ..writeByte(2)
      ..write(obj.clientId)
      ..writeByte(3)
      ..write(obj.clientSnapshot)
      ..writeByte(4)
      ..write(obj.items)
      ..writeByte(5)
      ..write(obj.subtotal)
      ..writeByte(6)
      ..write(obj.discountPercent)
      ..writeByte(7)
      ..write(obj.taxPercent)
      ..writeByte(8)
      ..write(obj.taxAmount)
      ..writeByte(9)
      ..write(obj.total)
      ..writeByte(10)
      ..write(obj.status)
      ..writeByte(11)
      ..write(obj.issuedDate)
      ..writeByte(12)
      ..write(obj.dueDate)
      ..writeByte(13)
      ..write(obj.notes)
      ..writeByte(14)
      ..write(obj.currency)
      ..writeByte(15)
      ..write(obj.isInterstate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InvoiceModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
