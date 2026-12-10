// main_layout.dart
// Main layout for the app.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';

// Import providers.
import 'package:provider/provider.dart';
import 'package:personal_portfolio/providers/landing_page_provider.dart';

// Import views.
import 'package:personal_portfolio/interface/views/views.dart';


class MainLayout extends StatelessWidget
{
  const MainLayout( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    final pageProvider = Provider.of< LandingPageProvider >( context, listen: false );
    
    return Scaffold(
      body: PageView(
        controller: pageProvider.scrollController,
        scrollDirection: Axis.vertical,

        children:
        [
          HomeView(),
          ProjectsView(),
        ],
      ),
    );
  }
}