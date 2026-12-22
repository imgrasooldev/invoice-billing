import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/expense.dart';

/// Name of a [ExpenseCategory] in the app's language.
String expenseCategoryName(AppLocalizations l10n, ExpenseCategory c) =>
    switch (c) {
      ExpenseCategory.materials => l10n.expenseCatMaterials,
      ExpenseCategory.tools => l10n.expenseCatTools,
      ExpenseCategory.fuel => l10n.expenseCatFuel,
      ExpenseCategory.vehicle => l10n.expenseCatVehicle,
      ExpenseCategory.phone => l10n.expenseCatPhone,
      ExpenseCategory.office => l10n.expenseCatOffice,
      ExpenseCategory.insurance => l10n.expenseCatInsurance,
      ExpenseCategory.travel => l10n.expenseCatTravel,
      ExpenseCategory.mileage => l10n.expenseCatMileage,
      ExpenseCategory.other => l10n.expenseCatOther,
    };

IconData expenseCategoryIcon(ExpenseCategory c) => switch (c) {
  ExpenseCategory.materials => Icons.inventory_2_outlined,
  ExpenseCategory.tools => Icons.handyman_outlined,
  ExpenseCategory.fuel => Icons.local_gas_station_outlined,
  ExpenseCategory.vehicle => Icons.directions_car_outlined,
  ExpenseCategory.phone => Icons.smartphone_outlined,
  ExpenseCategory.office => Icons.desk_outlined,
  ExpenseCategory.insurance => Icons.shield_outlined,
  ExpenseCategory.travel => Icons.luggage_outlined,
  ExpenseCategory.mileage => Icons.route_outlined,
  ExpenseCategory.other => Icons.receipt_long_outlined,
};
