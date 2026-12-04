// certificates_view.dart
// Certificates view for the app.

// Import Dart packages.
import 'dart:convert';

// Import Flutter packages.
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

// Import custom widgets.
import 'package:personal_portfolio/widgets/widgets.dart';


class CertificatesView extends StatefulWidget
{
  const CertificatesView( { super.key } );

  @override
  State< CertificatesView > createState() => _CertificatesViewState();
}

class _CertificatesViewState extends State< CertificatesView >
{
  late final Future< List< Map< String, dynamic > > > _certificates = _loadCertificates();

  Future< List< Map< String, dynamic > > > _loadCertificates() async
  {
    final source = await rootBundle.loadString( 'assets/certificates/certificates.json' );
    final decoded = jsonDecode( source ) as List< dynamic >;

    return decoded.cast< Map< String, dynamic > >();
  }

  @override
  Widget build( BuildContext context )
  {
    return Column(      
      children:
      [
        Container(
          padding: EdgeInsets.all( 16.0 ),
          alignment: Alignment.topCenter,
    
          child: Text(
            style: TextStyle( fontSize: 24.0, fontWeight: FontWeight.bold ),
    
            'Certified Courses',
          ),
        ),
    
        SizedBox(
          width: MediaQuery.of( context ).size.width * 0.8,
          height: MediaQuery.of( context ).size.height * 0.8,
    
          child: FutureBuilder< List< Map< String, dynamic > > >(
            future: _certificates,

            builder: ( context, snapshot )
            {
              if ( snapshot.connectionState != ConnectionState.done )
              {
                return const Center( child: CircularProgressIndicator() );
              }

              if ( snapshot.hasError || snapshot.data == null )
              {
                return const Center( child: Text( 'Could not load certificates' ) );
              }

              return CarouselContainer(
                items: snapshot.data!,
                itemBuilder: ( item ) => CertificateCard( item: item ),
              );
            },
          ),
        ),
      ],
    );
  }
}