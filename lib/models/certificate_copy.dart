// certificate_copy.dart
// Localized title and summary for one certificate.

// Import localization.
import 'package:personal_portfolio/l10n/app_localizations.dart';


/// Localized title and summary for one certificate.
class CertificateCopy
{
  // Title of the certificate.
  final String title;

  // Summary of the certificate.
  final String summary;

  const CertificateCopy(
    {
      required this.title,
      required this.summary,
    }
  );

  static const empty = CertificateCopy(
    title: '',
    summary: '',
  );

  /// Reads the arb strings for [id]. Keys use the id with hyphens replaced by underscores.
  static CertificateCopy of( AppLocalizations? l10n, String id )
  {
    if ( l10n == null ) return empty;

    switch ( id )
    {
      case 'aprende-go':
        return CertificateCopy(
          title: l10n.certificate_aprende_go_title,
          summary: l10n.certificate_aprende_go_summary,
        );

      default:
        return empty;
    }
  }
}
