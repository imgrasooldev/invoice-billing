/// Paper documents are printed on. US and Canadian businesses use Letter.
enum PaperSize { a4, letter, a5 }

/// How estimates and invoices look on paper.
enum DocumentLayout {
  /// Clean header with a thin accent rule. Suits most trades.
  classic,

  /// A solid accent band across the top with the title reversed out.
  bold,

  /// Black and white, no fills: cheapest to print.
  minimal,
}

/// Accent colours offered for documents, as ARGB. Each one keeps white
/// text readable (WCAG AA) when used as a fill.
abstract final class DocumentAccents {
  static const blue = 0xFF2347D6;
  static const ink = 0xFF15171C;
  static const green = 0xFF16794A;
  static const teal = 0xFF0F6E7A;
  static const red = 0xFFB3261E;
  static const plum = 0xFF6B2E8F;
  static const orange = 0xFFB24A00;

  static const List<int> all = [blue, ink, green, teal, red, plum, orange];
}
