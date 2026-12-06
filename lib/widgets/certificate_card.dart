// certificate_card.dart
// Certificate card widget for the app.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';

// Import widgets.
import 'package:personal_portfolio/widgets/portfolio_card.dart';

class CertificateCard extends StatelessWidget
{
  const CertificateCard(
    {
      super.key,
      required this.item,
    }
  );

  final Map< String, dynamic > item;

  @override
  Widget build( BuildContext context )
  {
    final instructor = item[ 'instructor' ] as String? ?? '';
    final date = item[ 'date' ] as String? ?? '';
    final subtitle = [ instructor, date ].where( ( part ) => part.isNotEmpty ).join( '  ·  ' );

    final url = item[ 'url' ] as String? ?? '';

    return PortfolioCard(
      image: item[ 'image' ] as String? ?? '',
      title: item[ 'title' ] as String? ?? '',
      description: item[ 'description' ] as String? ?? '',
      buttons: url.isEmpty
        ? const []
        : [ PortfolioLink( url: url, message: 'View Certificate' ) ],
      details: subtitle.isEmpty
        ? null
        : Text(
            subtitle,
            style: TextStyle(
              fontSize: 13.0,
              fontWeight: FontWeight.w500,
              height: 1.4,
              color: Colors.white.withValues( alpha: 0.55 ),
            ),
          ),
    );
  }
}
