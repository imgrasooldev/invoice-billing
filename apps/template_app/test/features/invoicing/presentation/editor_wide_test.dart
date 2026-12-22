import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/app/database/app_database.dart';
import 'package:template_app/features/invoicing/data/local/invoicing_local_source.dart';
import 'package:template_app/features/invoicing/data/repositories/local_invoicing_repositories.dart';
import 'package:template_app/features/invoicing/domain/entities/business_profile.dart';
import 'package:template_app/features/invoicing/domain/entities/document.dart';
import 'package:template_app/features/invoicing/domain/entities/trade.dart';
import 'package:template_app/features/invoicing/presentation/editor/document_editor_cubit.dart';
import 'package:template_app/features/invoicing/presentation/editor/document_editor_page.dart';
import 'package:template_app/features/invoicing/presentation/editor/draft_preview.dart';

import '../../../helpers/pump_app.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  Future<void> pumpEditor(WidgetTester tester, Size size) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final local = InvoicingLocalSource(db);
    final ids = SequentialIdGenerator();
    final clock = FixedClock(DateTime.utc(2027, 5, 3, 9));
    final profiles = LocalBusinessProfileRepository(local: local, clock: clock);
    final clients = LocalClientRepository(local: local, ids: ids, clock: clock);
    final documents = LocalDocumentRepository(
      local: local,
      profiles: profiles,
      ids: ids,
      clock: clock,
    );
    await tester.runAsync(
      () => profiles.saveProfile(
        const BusinessProfile(
          name: 'Murphy Plumbing',
          countryCode: 'IE',
          currencyCode: 'EUR',
          trade: Trade.plumber,
        ),
      ),
    );
    final cubit = DocumentEditorCubit(documents, clients, profiles, clock);
    addTearDown(cubit.close);
    await tester.runAsync(() => cubit.start(kind: DocumentKind.invoice));
    await tester.pumpApp(
      BlocProvider.value(
        value: cubit,
        child: DocumentEditorPage(
          clients: clients,
          items: LocalSavedItemRepository(local: local, ids: ids, clock: clock),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('a phone shows the form alone', (tester) async {
    await pumpEditor(tester, const Size(400, 860));
    expect(find.byType(DraftPreview), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
  }, timeout: const Timeout(Duration(seconds: 40)));

  testWidgets('a tablet shows the form and the PDF side by side', (
    tester,
  ) async {
    await pumpEditor(tester, const Size(1280, 800));
    expect(find.byType(DraftPreview), findsOneWidget);
    expect(find.byType(VerticalDivider), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
  }, timeout: const Timeout(Duration(seconds: 40)));
}
