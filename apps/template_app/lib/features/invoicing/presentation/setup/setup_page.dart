import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/country_preset.dart';
import '../../domain/entities/trade.dart';
import '../format/amounts.dart';
import '../widgets/document_labels.dart';
import '../widgets/labeled_field.dart';
import 'branding_section.dart';
import 'setup_cubit.dart';

/// Business details: the welcome step on first run, a settings page later.
class SetupPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<SetupCubit, SetupState>(
      listenWhen: (a, b) => a.status != b.status || b.failure != null,
      listener: (context, state) {
        if (state.failure != null) {
          context.showMessage(state.failure!.localized(l10n), isError: true);
        }
        // First run: the router guard moves on by itself once a profile
        // exists. From Settings, go back.
        if (state.status == SetupStatus.saved &&
            !state.isFirstRun &&
            context.canPop()) {
          context.pop();
        }
      },
      builder: (context, state) {
        if (state.status == SetupStatus.loading) {
          return const Scaffold(body: LoadingView());
        }
        return Scaffold(
          appBar: state.isFirstRun
              ? null
              : AppBar(title: Text(l10n.setupEditTitle)),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: maxContentWidth),
                child: _SetupForm(state: state),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SetupForm extends StatelessWidget {
  const new({required this.state});

  final SetupState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SetupCubit>();
    final profile = state.profile;

    String? error(String field) => switch (state.fieldErrors[field]) {
      BusinessProfile.nameRequired => l10n.setupNameRequired,
      BusinessProfile.nameTooLong => l10n.setupNameTooLong(
        BusinessProfile.nameMaxLength,
      ),
      BusinessProfile.vatNumberRequired => l10n.setupVatNumberRequired,
      _ => null,
    };

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        Space.lg,
        Space.lg,
        Space.lg,
        Space.xl,
      ),
      children: [
        if (state.isFirstRun) ...[
          Text(
            l10n.setupWelcomeTitle,
            style: context.text.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Space.gapSm,
          Text(
            l10n.setupWelcomeMessage,
            style: context.text.bodyLarge?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          Space.gapLg,
        ],
        _SectionLabel(l10n.setupTradeLabel),
        Space.gapSm,
        Wrap(
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            for (final trade in Trade.values)
              ChoiceChip(
                label: Text(context.tradeName(trade)),
                selected: profile.trade == trade,
                onSelected: (_) =>
                    cubit.update((p) => p.copyWith(trade: trade)),
              ),
          ],
        ),
        Space.gapLg,
        LabeledField(
          label: l10n.setupNameLabel,
          initial: profile.name,
          errorText: error('name'),
          autofillHints: const [AutofillHints.organizationName],
          onChanged: (v) => cubit.update((p) => p.copyWith(name: v)),
        ),
        Space.gapMd,
        DropdownMenu<CountryPreset>(
          expandedInsets: EdgeInsets.zero,
          label: Text(l10n.setupCountryLabel),
          initialSelection: CountryPreset.byCode(profile.countryCode),
          onSelected: (c) {
            if (c != null) cubit.selectCountry(c);
          },
          dropdownMenuEntries: [
            for (final c in CountryPreset.all)
              DropdownMenuEntry(
                value: c,
                label: '${_countryName(context, c.code)} · ${c.currencyCode}',
              ),
          ],
        ),
        Space.gapMd,
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: Text(l10n.setupVatRegistered),
                subtitle: Text(l10n.setupVatRegisteredHint),
                value: profile.vatRegistered,
                onChanged: (v) =>
                    cubit.update((p) => p.copyWith(vatRegistered: v)),
              ),
              if (profile.vatRegistered)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    Space.md,
                    0,
                    Space.md,
                    Space.md,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: LabeledField(
                          label: l10n.setupVatNumberLabel,
                          initial: profile.vatNumber,
                          errorText: error('vatNumber'),
                          onChanged: (v) =>
                              cubit.update((p) => p.copyWith(vatNumber: v)),
                        ),
                      ),
                      Space.gapSm,
                      Expanded(
                        flex: 2,
                        child: LabeledField(
                          key: ValueKey(profile.countryCode),
                          label: l10n.setupVatRateLabel,
                          initial: Amounts.editable(
                            profile.defaultTaxRateBasisPoints,
                            2,
                          ),
                          suffix: '%',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (v) => cubit.update(
                            (p) => p.copyWith(
                              defaultTaxRateBasisPoints:
                                  Amounts.parse(v, decimals: 2) ?? 0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        Space.gapMd,
        LabeledField(
          label: l10n.setupAddressLabel,
          initial: profile.address,
          maxLines: 3,
          autofillHints: const [AutofillHints.fullStreetAddress],
          onChanged: (v) => cubit.update((p) => p.copyWith(address: v)),
        ),
        Space.gapMd,
        LabeledField(
          label: l10n.setupEmailLabel,
          initial: profile.email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          onChanged: (v) => cubit.update((p) => p.copyWith(email: v)),
        ),
        Space.gapMd,
        LabeledField(
          label: l10n.setupPhoneLabel,
          initial: profile.phone,
          keyboardType: TextInputType.phone,
          autofillHints: const [AutofillHints.telephoneNumber],
          onChanged: (v) => cubit.update((p) => p.copyWith(phone: v)),
        ),
        Space.gapMd,
        LabeledField(
          label: l10n.setupPaymentLabel,
          helper: l10n.setupPaymentHint,
          initial: profile.paymentDetails,
          maxLines: 3,
          onChanged: (v) => cubit.update((p) => p.copyWith(paymentDetails: v)),
        ),
        Space.gapLg,
        _SectionLabel(l10n.brandingTitle),
        Space.gapSm,
        BrandingSection(
          logo: profile.logoPng,
          signature: profile.signaturePng,
          onLogo: (png) => cubit.update(
            (p) => p.copyWith(logoPng: png, clearLogo: png == null),
          ),
          onSignature: (png) => cubit.update(
            (p) => p.copyWith(signaturePng: png, clearSignature: png == null),
          ),
        ),
        Space.gapLg,
        Row(
          children: [
            Icon(
              Icons.lock_outline,
              size: 18,
              color: context.colors.onSurfaceVariant,
            ),
            Space.gapSm,
            Expanded(
              child: Text(
                l10n.setupPrivacyNote,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        Space.gapLg,
        AppButton(
          label: state.isFirstRun ? l10n.setupStart : l10n.actionSave,
          expand: true,
          isLoading: state.status == SetupStatus.saving,
          onPressed: cubit.save,
        ),
      ],
    );
  }

  static String _countryName(BuildContext context, String code) {
    final l10n = context.l10n;
    return switch (code) {
      'IE' => l10n.countryIE,
      'GB' => l10n.countryGB,
      'DE' => l10n.countryDE,
      'AT' => l10n.countryAT,
      'NL' => l10n.countryNL,
      'BE' => l10n.countryBE,
      'FR' => l10n.countryFR,
      'ES' => l10n.countryES,
      'PT' => l10n.countryPT,
      'IT' => l10n.countryIT,
      'PL' => l10n.countryPL,
      'SE' => l10n.countrySE,
      'DK' => l10n.countryDK,
      'FI' => l10n.countryFI,
      'US' => l10n.countryUS,
      'CA' => l10n.countryCA,
      'AU' => l10n.countryAU,
      _ => code,
    };
  }
}

class _SectionLabel extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w600),
  );
}
