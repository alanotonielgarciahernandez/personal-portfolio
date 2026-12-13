// certificate_overlay.dart
// Certificate list shown over the projects screen.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';

// Import models.
import 'package:personal_portfolio/models/certificate_model.dart';

// Import helpers.
import 'package:personal_portfolio/helpers/html_extensions.dart';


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
                color: const Color( 0xFF16161C ),
                borderRadius: BorderRadius.circular( 20.0 ),
                border: Border.all( color: Colors.white.withValues( alpha: 0.1 ) ),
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
                        const Expanded(
                          child: Text(
                            'Certificates',

                            style: TextStyle(
                              fontSize: 20.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        IconButton(
                          tooltip: 'Close',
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

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children:
      [
        Text(
          certificate.title,

          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
        ),

        const SizedBox( height: 6.0 ),

        Text(
          '${ certificate.instructor }  ·  ${ certificate.year }',

          style: TextStyle(
            fontSize: 13.0,
            color: Colors.white.withValues( alpha: 0.55 ),
          ),
        ),

        const SizedBox( height: 10.0 ),

        Text(
          certificate.summary,

          style: TextStyle(
            fontSize: 14.0,
            height: 1.55,
            color: Colors.white.withValues( alpha: 0.78 ),
          ),
        ),

        const SizedBox( height: 12.0 ),

        TextButton(
          onPressed: () => openInNewTab( certificate.url ),
          child: const Text( 'View Certificate' ),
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
        SizedBox( width: 220.0, child: image ),
        Expanded( child: copy ),
      ],
    );
  }
}
