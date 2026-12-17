import 'package:material_ui/material_ui.dart';

import '../../../l10n/l10n.dart';

/// What happens to the user's data, in one plain sentence.
///
/// TradeBill collects nothing: no account, analytics, crash reports or
/// ads. So there are no switches here, and the Play "Data safety" form is
/// "No data collected".
class PrivacySection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: ListTile(
        leading: const Icon(Icons.lock_outline),
        title: Text(l10n.privacyLocalOnly),
        subtitle: Text(l10n.privacyLocalOnlyHint),
      ),
    );
  }
}
