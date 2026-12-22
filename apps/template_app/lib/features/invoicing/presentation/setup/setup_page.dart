import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/country_preset.dart';
import '../../domain/entities/document_style.dart';
import '../../domain/entities/trade.dart';
import '../../domain/entities/vat_exemption.dart';
import '../format/amounts.dart';
import '../widgets/document_labels.dart';
import '../widgets/field_group.dart';
import '../widgets/tax_label.dart';
import 'branding_section.dart';
import 'document_defaults_section.dart';
import 'setup_cubit.dart';

/// Business details: a three-step welcome on first run, one calm settings
/// page afterwards.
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
        return state.isFirstRun
            ? _Wizard(state: state)
            : _EditPage(state: state);
      },
    );
  }
}

// ------------------------------------------------------------------ wizard

class _Wizard extends StatefulWidget {
  const new({required this.state});

  final SetupState state;

  @override
  State<_Wizard> createState() => _WizardState();
}

class _WizardState extends State<_Wizard> {
  static const _steps = 4;
  int _step = 0;

  void _next() {
    final cubit = context.read<SetupCubit>();
    if ((_step == 1 || _step == 2) && !cubit.checkDetails()) return;
    if (_step < _steps - 1) {
      setState(() => _step++);
    } else {
      unawaited(cubit.save());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = widget.state;
    // A failed save sends the user back to the step with the problem.
    final errorStep =
        state.fieldErrors.keys.any((f) => f != 'iban' && f != 'bic') ? 1 : 2;
    if (state.fieldErrors.isNotEmpty && _step != errorStep) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _step = errorStep);
      });
    }

    final (title, hint, content) = switch (_step) {
      0 => (l10n.setupTradeLabel, l10n.setupTradeHint, _TradeStep(state)),
      1 => (
        l10n.setupBusinessTitle,
        l10n.setupBusinessHint,
        _BusinessStep(state),
      ),
      2 => (l10n.setupContactTitle, l10n.setupContactHint, _ContactStep(state)),
      _ => (l10n.setupLookTitle, l10n.setupLookHint, _LookStep(state)),
    };

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _step--);
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.sm,
                      Space.sm,
                      Space.lg,
                      0,
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 48,
                          child: _step == 0
                              ? null
                              : IconButton(
                                  tooltip: MaterialLocalizations.of(context)
                                      .backButtonTooltip,
                                  icon: const Icon(Icons.arrow_back),
                                  onPressed: () => setState(() => _step--),
                                ),
                        ),
                        Space.gapSm,
                        Expanded(
                          child: _Progress(step: _step, total: _steps),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      switchInCurve: Curves.easeOutCubic,
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween(
                            begin: const Offset(0.04, 0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: ListView(
                        key: ValueKey(_step),
                        padding: const EdgeInsets.fromLTRB(
                          Space.lg,
                          Space.lg,
                          Space.lg,
                          Space.xl,
                        ),
                        children: [
                          Semantics(
                            header: true,
                            child: Text(
                              title,
                              style: context.text.headlineMedium,
                            ),
                          ),
                          Space.gapSm,
                          Text(
                            hint,
                            style: context.text.bodyLarge?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                          Space.gapLg,
                          content,
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.lg,
                      Space.sm,
                      Space.lg,
                      Space.lg,
                    ),
                    child: AppButton(
                      label: _step == _steps - 1
                          ? l10n.setupStart
                          : l10n.setupContinue,
                      expand: true,
                      isLoading: state.status == SetupStatus.saving,
                      onPressed: _next,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Three bars at the top: done ones in ink, the rest in a hairline grey.
class _Progress extends StatelessWidget {
  const new({required this.step, required this.total});

  final int step;
  final int total;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.setupStepOf(step + 1, total),
    child: Row(
      children: [
        for (var i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              height: 4,
              decoration: BoxDecoration(
                color: i <= step
                    ? context.colors.inverseSurface
                    : context.colors.outlineVariant,
                borderRadius: const BorderRadius.all(Radius.circular(2)),
              ),
            ),
          ),
        ],
      ],
    ),
  );
}

// --------------------------------------------------------------- edit page

class _EditPage extends StatelessWidget {
  const new({required this.state});

  final SetupState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.setupEditTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.lg,
              Space.xl,
            ),
            children: [
              _Heading(l10n.setupTradeLabel),
              _TradeStep(state),
              Space.gapXl,
              _BusinessStep(state),
              Space.gapXl,
              _ContactStep(state),
              Space.gapXl,
              DocumentDefaultsSection(
                profile: state.profile,
                nextNumbers: state.nextNumbers,
                fieldErrors: state.fieldErrors,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.lg,
            Space.sm,
            Space.lg,
            Space.md,
          ),
          child: AppButton(
            label: l10n.actionSave,
            expand: true,
            isLoading: state.status == SetupStatus.saving,
            onPressed: context.read<SetupCubit>().save,
          ),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: Space.xs, bottom: Space.sm),
    child: Text(
      text,
      style: context.text.labelLarge?.copyWith(
        color: context.colors.onSurfaceVariant,
      ),
    ),
  );
}

// ------------------------------------------------------------------- steps

class _TradeStep extends StatelessWidget {
  const new(this.state);

  final SetupState state;

  @override
  Widget build(BuildContext context) => ChoiceTiles<Trade>(
    options: Trade.values,
    selected: state.profile.trade,
    label: context.tradeName,
    onSelected: (trade) =>
        context.read<SetupCubit>().update((p) => p.copyWith(trade: trade)),
  );
}

class _BusinessStep extends StatelessWidget {
  const new(this.state);

  final SetupState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SetupCubit>();
    final profile = state.profile;
    final country = CountryPreset.byCode(profile.countryCode);

    String? error(String field) => switch (state.fieldErrors[field]) {
      BusinessProfile.nameRequired => l10n.setupNameRequired,
      BusinessProfile.nameTooLong => l10n.setupNameTooLong(
        BusinessProfile.nameMaxLength,
      ),
      BusinessProfile.vatNumberRequired => l10n.setupVatNumberRequired,
      BusinessProfile.withholdingInvalid => l10n.editorWithholdingInvalid,
      _ => null,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FieldGroup(
          title: l10n.setupBusinessGroup,
          children: [
            GroupTextField(
              label: l10n.setupNameLabel,
              hint: l10n.setupNameHint,
              initial: profile.name,
              errorText: error('name'),
              textCapitalization: TextCapitalization.words,
              autofillHints: const [AutofillHints.organizationName],
              onChanged: (v) => cubit.update((p) => p.copyWith(name: v)),
            ),
            GroupTile(
              label: l10n.setupCountryLabel,
              value:
                  '${countryName(context, country.code)} · '
                  '${country.currencyCode}',
              onTap: () async {
                final picked = await _pickCountry(context, country);
                if (picked != null) cubit.selectCountry(picked);
              },
            ),
          ],
        ),
        Space.gapLg,
        FieldGroup(
          title: l10n.setupVatGroup,
          footer: profile.vatRegistered ? null : l10n.setupVatRegisteredHint,
          children: [
            GroupSwitch(
              label: l10n.setupVatRegistered,
              value: profile.vatRegistered,
              onChanged: (v) =>
                  cubit.update((p) => p.copyWith(vatRegistered: v)),
            ),
            if (!profile.vatRegistered)
              GroupTextField(
                key: ValueKey('exempt-${profile.countryCode}'),
                label: l10n.setupVatExemptLabel,
                hint: VatExemption.noteFor(profile.countryCode).isEmpty
                    ? l10n.setupVatExemptHint
                    : VatExemption.noteFor(profile.countryCode),
                initial: profile.vatExemptionNote,
                maxLines: 2,
                keyboardType: TextInputType.multiline,
                onChanged: (v) =>
                    cubit.update((p) => p.copyWith(vatExemptionNote: v)),
              ),
            if (profile.vatRegistered) ...[
              GroupTextField(
                label: l10n.setupVatNumberLabel,
                hint: l10n.setupVatNumberHint(country.code),
                initial: profile.vatNumber,
                errorText: error('vatNumber'),
                textCapitalization: TextCapitalization.characters,
                onChanged: (v) => cubit.update((p) => p.copyWith(vatNumber: v)),
              ),
              GroupTextField(
                key: ValueKey(profile.countryCode),
                label: l10n.setupVatRateLabel,
                initial: Amounts.editable(profile.defaultTaxRateBasisPoints, 2),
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
              GroupSwitch(
                label: l10n.pricesIncludeTax(
                  taxLabel(l10n, profile.countryCode),
                ),
                value: profile.pricesIncludeTax,
                onChanged: (v) =>
                    cubit.update((p) => p.copyWith(pricesIncludeTax: v)),
              ),
            ],
          ],
        ),
        // Not asked on first run: setup stays short.
        if (!state.isFirstRun) ...[
          Space.gapLg,
          FieldGroup(
            footer: l10n.setupMileageHint,
            children: [
              GroupTextField(
                key: ValueKey('mileage-${profile.countryCode}'),
                label: l10n.setupMileageLabel(
                  country.usesMiles ? l10n.distanceMiles : l10n.distanceKm,
                ),
                prefix:
                    '${NumberFormat.simpleCurrency(name: profile.currencyCode).currencySymbol} ',
                initial: profile.tripRateMinor == 0
                    ? ''
                    : Amounts.editable(profile.tripRateMinor, 2),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (v) => cubit.update(
                  (p) => p.copyWith(
                    mileageRateMinor: Amounts.parse(v, decimals: 2) ?? 0,
                  ),
                ),
              ),
            ],
          ),
        ],
        if (country.usesWithholding || profile.withholdingBasisPoints != 0) ...[
          Space.gapLg,
          FieldGroup(
            title: withholdingLabel(l10n, profile.countryCode),
            footer: l10n.setupWithholdingHint,
            children: [
              GroupTextField(
                key: ValueKey('withholding-${profile.countryCode}'),
                label: l10n.setupWithholdingLabel,
                hint: switch (country.withholdingChoicesBasisPoints) {
                  [final usual, ...] => Amounts.editable(usual, 2),
                  _ => '0',
                },
                initial: profile.withholdingBasisPoints == 0
                    ? ''
                    : Amounts.editable(profile.withholdingBasisPoints, 2),
                suffix: '%',
                errorText: error('withholding'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (v) => cubit.update(
                  (p) => p.copyWith(
                    withholdingBasisPoints: Amounts.parse(v, decimals: 2) ?? 0,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Future<CountryPreset?> _pickCountry(
    BuildContext context,
    CountryPreset current,
  ) => showModalBottomSheet<CountryPreset>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      maxChildSize: 0.95,
      builder: (context, scroll) => ListView(
        controller: scroll,
        padding: const EdgeInsets.only(bottom: Space.lg),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.sm),
            child: Text(
              context.l10n.setupCountryLabel,
              style: context.text.titleLarge,
            ),
          ),
          for (final c in CountryPreset.all)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: Space.lg),
              title: Text(countryName(context, c.code)),
              subtitle: Text(
                [
                  c.currencyCode,
                  if (c.standardRateBasisPoints > 0)
                    context.l10n.setupCountryVat(
                      Amounts.rate(c.standardRateBasisPoints),
                    ),
                ].join(' · '),
              ),
              trailing: c == current
                  ? Icon(Icons.check, color: context.colors.primary)
                  : null,
              selected: c == current,
              onTap: () => Navigator.of(context).pop(c),
            ),
        ],
      ),
    ),
  );
}

class _ContactStep extends StatelessWidget {
  const new(this.state);

  final SetupState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SetupCubit>();
    final profile = state.profile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FieldGroup(
          title: l10n.setupContactGroup,
          children: [
            GroupTextField(
              label: l10n.setupAddressLabel,
              initial: profile.address,
              maxLines: 3,
              keyboardType: TextInputType.multiline,
              autofillHints: const [AutofillHints.fullStreetAddress],
              onChanged: (v) => cubit.update((p) => p.copyWith(address: v)),
            ),
            GroupTextField(
              label: l10n.setupEmailLabel,
              initial: profile.email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              onChanged: (v) => cubit.update((p) => p.copyWith(email: v)),
            ),
            GroupTextField(
              label: l10n.setupPhoneLabel,
              initial: profile.phone,
              keyboardType: TextInputType.phone,
              autofillHints: const [AutofillHints.telephoneNumber],
              onChanged: (v) => cubit.update((p) => p.copyWith(phone: v)),
            ),
          ],
        ),
        Space.gapLg,
        FieldGroup(
          title: l10n.setupPaymentLabel,
          footer: profile.currencyCode == 'EUR'
              ? l10n.setupIbanQrHint
              : l10n.setupPaymentHint,
          children: [
            GroupTextField(
              label: l10n.setupIbanLabel,
              hint: 'DE89 3704 0044 0532 0130 00',
              initial: profile.iban,
              errorText: state.fieldErrors['iban'] == null
                  ? null
                  : l10n.setupIbanInvalid,
              textCapitalization: TextCapitalization.characters,
              onChanged: (v) => cubit.update((p) => p.copyWith(iban: v)),
            ),
            GroupTextField(
              label: l10n.setupBicLabel,
              hint: l10n.setupBicHint,
              initial: profile.bic,
              errorText: state.fieldErrors['bic'] == null
                  ? null
                  : l10n.setupBicInvalid,
              textCapitalization: TextCapitalization.characters,
              onChanged: (v) => cubit.update((p) => p.copyWith(bic: v)),
            ),
            GroupTextField(
              label: l10n.setupPaymentFieldLabel,
              hint: l10n.setupPaymentFieldHint,
              initial: profile.paymentDetails,
              maxLines: 3,
              keyboardType: TextInputType.multiline,
              onChanged: (v) =>
                  cubit.update((p) => p.copyWith(paymentDetails: v)),
            ),
          ],
        ),
        Space.gapLg,
        _Heading(l10n.brandingTitle),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.lock_outline,
              size: 16,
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
      ],
    );
  }
}

/// The country's name in the app language.
String countryName(BuildContext context, String code) {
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

/// Last step: how documents look, with a live drawing of the page.
class _LookStep extends StatelessWidget {
  const new(this.state);

  final SetupState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SetupCubit>();
    final profile = state.profile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 260,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.colors.surfaceContainerHigh,
            borderRadius: Corners.lgBorder,
          ),
          child: _PagePreview(
            layout: profile.layout,
            accent: Color(profile.accentArgb),
          ),
        ),
        Space.gapLg,
        ChoiceTiles<DocumentLayout>(
          options: DocumentLayout.values,
          selected: profile.layout,
          label: (layout) => switch (layout) {
            DocumentLayout.classic => l10n.styleClassic,
            DocumentLayout.bold => l10n.styleBold,
            DocumentLayout.minimal => l10n.styleMinimal,
          },
          onSelected: (layout) =>
              cubit.update((p) => p.copyWith(layout: layout)),
        ),
        if (profile.layout != DocumentLayout.minimal) ...[
          Space.gapMd,
          AccentPicker(
            selected: profile.accentArgb,
            onSelected: (argb) =>
                cubit.update((p) => p.copyWith(accentArgb: argb)),
          ),
        ],
      ],
    );
  }
}

/// A small drawing of an invoice page in [layout] and [accent].
class _PagePreview extends StatelessWidget {
  const new({required this.layout, required this.accent});

  final DocumentLayout layout;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final ink = c.onSurface;
    final colour = layout == DocumentLayout.minimal ? ink : accent;
    final line = c.outlineVariant;
    Widget bar(double width, double height, Color color) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );

    final head = switch (layout) {
      DocumentLayout.bold => Container(
        color: colour,
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            bar(80, 8, c.surface),
            const SizedBox(height: 8),
            bar(48, 4, c.surface.withValues(alpha: 0.7)),
          ],
        ),
      ),
      _ => Container(
        padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
        decoration: layout == DocumentLayout.classic
            ? BoxDecoration(
                border: Border(bottom: BorderSide(color: colour, width: 3)),
              )
            : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            bar(80, 8, colour),
            const SizedBox(height: 8),
            bar(48, 4, line),
          ],
        ),
      ),
    };

    return ExcludeSemantics(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 164,
        height: 224,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: c.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              color: c.shadow.withValues(alpha: 0.12),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            head,
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  bar(56, 4, line),
                  const SizedBox(height: 12),
                  Container(
                    height: 12,
                    color: layout == DocumentLayout.bold
                        ? colour
                        : c.surfaceContainerHigh,
                  ),
                  for (final w in const [140.0, 140.0, 140.0, 110.0]) ...[
                    const SizedBox(height: 7),
                    bar(w, 4, line),
                  ],
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerRight,
                    child: bar(56, 8, ink),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
