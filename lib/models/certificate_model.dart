// certificate_model.dart
// Certificate content loaded from assets/certificates/certificates.json.

/// Certificate content loaded from assets/certificates/certificates.json.
class Certificate
{
  // ID of the certificate.
  final String id;

  // Title shown as text on the certificate.
  final String title;

  // Summary shown under the title.
  final String summary;

  // Image path shown under the summary.
  final String imagePath;

  // URL to the certificate.
  final String url;

  // Instructor name.
  final String instructor;

  // Year of the certificate.
  final String year;

  Certificate(
    {
      required this.id,
      required this.title,
      required this.summary,
      required this.imagePath,
      required this.url,
      required this.instructor,
      required this.year,
    }
  );

  /// Reads one certificate object. Every value is a string.
  factory Certificate.fromJson( Map< String, dynamic > json )
  {
    return Certificate(
      id: json[ 'id' ] as String,
      title: json[ 'title' ] as String,
      summary: json[ 'summary' ] as String,
      imagePath: json[ 'imagePath' ] as String,
      url: json[ 'url' ] as String,
      instructor: json[ 'instructor' ] as String,
      year: json[ 'year' ] as String,
    );
  }
}
