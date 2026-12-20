// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_plans_dao.dart';

// ignore_for_file: type=lint
mixin _$PaymentPlansDaoMixin on DatabaseAccessor<AppDatabase> {
  $PaymentPlansTableTable get paymentPlansTable =>
      attachedDatabase.paymentPlansTable;
  PaymentPlansDaoManager get managers => PaymentPlansDaoManager(this);
}

class PaymentPlansDaoManager {
  final _$PaymentPlansDaoMixin _db;
  PaymentPlansDaoManager(this._db);
  $$PaymentPlansTableTableTableManager get paymentPlansTable =>
      $$PaymentPlansTableTableTableManager(
        _db.attachedDatabase,
        _db.paymentPlansTable,
      );
}
