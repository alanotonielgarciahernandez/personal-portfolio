// app.dart
// Landing page for the app.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

import 'package:provider/provider.dart';
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/providers/landing_page_provider.dart';

// Import screens.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/interface/views/screens.dart';

class App extends StatelessWidget
{
  const App( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    final pageProvider = Provider.of< LandingPageProvider >( context, listen: false );

    return PageView(
      controller: pageProvider.scrollController,
      scrollDirection: Axis.vertical,

      children: [
        HomeScreen(),
        ProjectsScreen(),
        CertificatesScreen(),
      ],
    );
  }
}
