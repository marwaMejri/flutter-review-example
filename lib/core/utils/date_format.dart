import 'package:material_ui_packages_migration/features/releases/domain/entities/release.dart';

const List<String> _months = <String>[
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// Formats [date] as the app shows it, for example `1 October 2026`.
String formatDate(DateTime date) =>
    '${date.day} ${_months[date.month - 1]} ${date.year}';

/// Formats the month of [date], for example `October 2026`.
String formatMonth(DateTime date) => '${_months[date.month - 1]} ${date.year}';

/// The title of [release] in a list, for example `3.0.0, 1 October 2026`.
String releaseTitle(Release release) =>
    '${release.version}, ${formatDate(release.date)}';
