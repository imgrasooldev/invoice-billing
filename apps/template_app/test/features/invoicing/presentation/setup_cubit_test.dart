import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/country_preset.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';
import 'package:template_app/features/invoicing/domain/repositories/invoicing_repositories.dart';
import 'package:template_app/features/invoicing/presentation/setup/setup_cubit.dart';

class _Profiles implements BusinessProfileRepository {
  const new(this.profile);

  final BusinessProfile? profile;

  @override
  Stream<BusinessProfile?> watchProfile() => Stream.value(profile);

  @override
  Future<Result<BusinessProfile?>> getProfile() async => Result.ok(profile);

  @override
  Future<Result<BusinessProfile>> saveProfile(BusinessProfile p) async =>
      Result.ok(p);
}

void main() {
  group('first run', () {
    test("starts in the phone's country with its local prefixes", () async {
      final cubit = SetupCubit(
        const _Profiles(null),
        deviceCountryCode: () => 'DE',
      );
      await cubit.start();

      final p = cubit.state.profile;
      expect(p.countryCode, 'DE');
      expect(p.defaultTaxRateBasisPoints, 1900);
      expect(p.invoicePrefix, 'RE');
      expect(p.estimatePrefix, 'AN');
      expect(p.creditNotePrefix, 'GS');
      await cubit.close();
    });

    test('keeps the default for a region the app has no preset for', () async {
      final cubit = SetupCubit(
        const _Profiles(null),
        deviceCountryCode: () => 'PK',
      );
      await cubit.start();

      expect(cubit.state.profile.countryCode, 'IE');
      expect(cubit.state.profile.invoicePrefix, 'INV');
      await cubit.close();
    });

    test("a saved profile is never changed by the phone's region", () async {
      const saved = BusinessProfile(
        name: 'Murphy Electrical',
        countryCode: 'IE',
        currencyCode: 'EUR',
        trade: Trade.electrician,
        defaultTaxRateBasisPoints: 2300,
      );
      final cubit = SetupCubit(
        const _Profiles(saved),
        deviceCountryCode: () => 'FR',
      );
      await cubit.start();

      expect(cubit.state.profile, saved);
      await cubit.close();
    });
  });

  group('selectCountry', () {
    test('swaps prefixes the user has not changed', () async {
      final cubit = SetupCubit(const _Profiles(null));
      await cubit.start();

      cubit.selectCountry(CountryPreset.byCode('FR'));
      expect(cubit.state.profile.invoicePrefix, 'FAC');
      expect(cubit.state.profile.estimatePrefix, 'DEV');

      cubit.selectCountry(CountryPreset.byCode('NL'));
      expect(cubit.state.profile.invoicePrefix, 'F');
      expect(cubit.state.profile.estimatePrefix, 'OFF');
      // The usual mileage rate follows too, unless the user typed one.
      expect(cubit.state.profile.mileageRateMinor, 23);
      cubit
        ..update((p) => p.copyWith(mileageRateMinor: 35))
        ..selectCountry(CountryPreset.byCode('DE'));
      expect(cubit.state.profile.mileageRateMinor, 35);
      await cubit.close();
    });

    test('keeps a prefix the user typed', () async {
      final cubit = SetupCubit(const _Profiles(null));
      await cubit.start();

      cubit
        ..update((p) => p.copyWith(invoicePrefix: 'MUR'))
        ..selectCountry(CountryPreset.byCode('DE'));

      expect(cubit.state.profile.invoicePrefix, 'MUR');
      expect(cubit.state.profile.estimatePrefix, 'AN');
      await cubit.close();
    });
  });
}
