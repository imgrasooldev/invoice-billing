import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';
import 'package:template_app/features/invoicing/domain/repositories/invoicing_repositories.dart';
import 'package:template_app/features/invoicing/presentation/home/documents_cubit.dart';
import 'package:template_app/features/invoicing/presentation/home/documents_page.dart';
import 'package:template_app/features/invoicing/presentation/setup/setup_cubit.dart';
import 'package:template_app/features/invoicing/presentation/setup/setup_page.dart';
import 'package:template_app/l10n/l10n.dart';

import '../helpers/pump_app.dart';

const _profile = BusinessProfile(
  name: 'Murphy Plumbing',
  countryCode: 'IE',
  currencyCode: 'EUR',
  trade: Trade.plumber,
);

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

class _NoDocuments implements DocumentRepository {
  @override
  Stream<List<Document>> watchDocuments({DocumentKind? kind}) =>
      Stream.value(const []);

  @override
  Future<Result<int>> createDueRepeats(DateTime today) async =>
      const Result.ok(0);

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError(invocation.memberName.toString());
}

/// Platform accessibility rules every screen should pass: tap targets big
/// enough for a thumb (48 dp Android, 44 pt iOS), every button labelled for
/// screen readers, and readable text contrast (WCAG AA).
///
/// Add each new page to `screens`.
void main() {
  final screens = <String, Widget Function()>{
    'business setup': () => BlocProvider(
      create: (_) {
        final cubit = SetupCubit(const _Profiles(null));
        unawaited(cubit.start());
        return cubit;
      },
      child: const SetupPage(),
    ),
    'documents (empty)': () => BlocProvider(
      create: (_) => DocumentsCubit(
        _NoDocuments(),
        const _Profiles(_profile),
        FixedClock(DateTime.utc(2027, 1, 10)),
      )..start(),
      child: const DocumentsPage(),
    ),
    'business details (edit)': () => BlocProvider(
      create: (_) {
        final cubit = SetupCubit(const _Profiles(_profile));
        unawaited(cubit.start());
        return cubit;
      },
      child: const SetupPage(),
    ),
  };

  for (final MapEntry(key: name, value: build) in screens.entries) {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      testWidgets('$name (${mode.name}) meets accessibility guidelines', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        await tester.pumpApp(build(), themeMode: mode);
        await tester.pump();
        await tester.pump();

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  }

  // Long German or French words must not overflow on a small phone with
  // larger system text: an overflow fails the test with an exception.
  for (final locale in AppLocalizations.supportedLocales) {
    for (final MapEntry(key: name, value: build) in screens.entries) {
      testWidgets('$name fits in ${locale.languageCode}', (tester) async {
        tester.view
          ..physicalSize = const Size(360, 740)
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        await tester.pumpApp(build(), locale: locale);
        await tester.pump();
        await tester.pump();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
