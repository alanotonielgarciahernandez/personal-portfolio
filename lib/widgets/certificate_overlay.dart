// certificate_overlay.dart
// Certificate list shown over the projects screen.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';

// Import localization.
import 'package:personal_portfolio/l10n/app_localizations.dart';

// Import models.
import 'package:personal_portfolio/models/certificate_copy.dart';
import 'package:personal_portfolio/models/certificate_model.dart';

// Import helpers.
import 'package:personal_portfolio/helpers/html_extensions.dart';

// Import theme.
import 'package:personal_portfolio/theme/app_theme.dart';


class CertificateOverlay extends StatelessWidget
{
  const CertificateOverlay(
    {
      super.key,
      required this.certificates,
      required this.onClose,
    }
  );

  final List< Certificate > certificates;
  final VoidCallback onClose;

  @override
  Widget build( BuildContext context )
  {
    final width = MediaQuery.sizeOf( context ).width;

    return SafeArea(
      child: Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 760.0,
          maxHeight: MediaQuery.sizeOf( context ).height * 0.82,
        ),

        child: Padding(
          padding: EdgeInsets.symmetric( horizontal: width < 700.0 ? 16.0 : 24.0 ),

          child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular( 20.0 ),
                border: Border.all( color: AppTheme.ink( context, 0.1 ) ),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children:
                [
                  Padding(
                    padding: const EdgeInsets.fromLTRB( 20.0, 12.0, 8.0, 0.0 ),

                    child: Row(
                      children:
                      [
                        Expanded(
                          child: Text(
                            AppLocalizations.of( context )?.certificates_title ?? 'Certificates',
                            style: Theme.of( context ).textTheme.titleLarge,
                          ),
                        ),

                        IconButton(
                          tooltip: AppLocalizations.of( context )?.certificates_close_button_tooltip ?? 'Close',
                          onPressed: onClose,
                          icon: const Icon( Icons.close_rounded ),
                        ),
                      ],
                    ),
                  ),

                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf( context ).height * 0.68,
                    ),

                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: const EdgeInsets.fromLTRB( 20.0, 8.0, 20.0, 20.0 ),
                      itemCount: certificates.length,
                      separatorBuilder: ( context, index ) => const SizedBox( height: 16.0 ),

                      itemBuilder: ( context, index ) => _CertificateRow( certificate: certificates[ index ] ),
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

class _CertificateRow extends StatelessWidget
{
  const _CertificateRow( { required this.certificate } );

  final Certificate certificate;

  @override
  Widget build( BuildContext context )
  {
    final narrow = MediaQuery.sizeOf( context ).width < 700.0;
    final text = CertificateCopy.of( AppLocalizations.of( context ), certificate.id );

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children:
      [
        Text(
          text.title,

          style: Theme.of( context ).textTheme.titleSmall?.copyWith(
            color: AppTheme.ink( context ),
          ),
        ),

        const SizedBox( height: 6.0 ),

        Text(
          '${ certificate.instructor }  ·  ${ certificate.year }',

          style: Theme.of( context ).textTheme.labelMedium?.copyWith(
            color: AppTheme.ink( context, 0.55 ),
          ),
        ),

        const SizedBox( height: 10.0 ),

        Text(
          text.summary,

          style: Theme.of( context ).textTheme.bodySmall?.copyWith(
            color: AppTheme.ink( context, 0.78 ),
          ),
        ),

        const SizedBox( height: 12.0 ),

        TextButton(
          onPressed: () => openInNewTab( certificate.url ),
          child: Text( AppLocalizations.of( context )?.certificates_view_certificate_button_text ?? 'View Certificate' ),
        ),
      ],
    );

    final image = ClipRRect(
      borderRadius: BorderRadius.circular( 12.0 ),

      child: Image.asset(
        certificate.imagePath,
        fit: BoxFit.contain,
      ),
    );

    if ( narrow )
    {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12.0,

        children:
        [
          image,
          copy,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16.0,

      children:
      [
        SizedBox( width: 220.0, height: 160.0, child: image ),
        Expanded( child: copy ),
      ],
    );
  }
}
