import 'domain/entities/document.dart';

/// Every invoicing URL, in one place.
abstract final class InvoicingRoutes {
  static const home = '/documents';
  static const clients = '/clients';
  static const setup = '/setup';
  static const items = '/items';
  static const time = '/time';
  static const reports = '/reports';
  static const expenses = '/expenses';
  static const expenseNew = '/expenses/new';
  static const expensePattern = '/expenses/:id';

  static const newPattern = '/document/new/:kind';
  static const editPattern = '/document/:id/edit';
  static const viewPattern = '/document/:id';

  /// Whether [location] is one of this feature's pages (or the app root,
  /// which leads to [home]).
  static bool owns(String location) =>
      location == '/' ||
      location == home ||
      location == clients ||
      location.startsWith('$clients/') ||
      location == reports ||
      location == time ||
      location == expenses ||
      location.startsWith('$expenses/') ||
      location.startsWith('/document/');

  /// A new document; with [clientId] that client is already chosen.
  static String create(DocumentKind kind, {String? clientId}) =>
      '/document/new/${kind.name}'
      '${clientId == null ? '' : '?client=${Uri.encodeQueryComponent(clientId)}'}';
  static String client(String id) => '$clients/$id';
  static String edit(String id) => '/document/$id/edit';
  static String view(String id) => '/document/$id';
  static String expense(String id) => '$expenses/$id';

  static DocumentKind kindFromPath(String? value) =>
      DocumentKind.values.asNameMap()[value] ?? DocumentKind.estimate;
}
