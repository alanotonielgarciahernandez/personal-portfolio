// main.dart
// Run application.

// Import Flutter web plugins.
import 'package:flutter_web_plugins/url_strategy.dart';

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

// Import Provider.
import 'package:provider/provider.dart';

// Import Providers.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/providers/landing_page_provider.dart';

// Import App Theme.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/theme/app_theme.dart';

// Import App Router.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/router/router.dart';


void main() {
  usePathUrlStrategy();
  runApp( const AppState() );
}

class AppState extends StatelessWidget
{
  const AppState( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: ( _ ) => LandingPageProvider(),
        ),
      ],

      child: MyApp(),
    );
  }
}

class MyApp extends StatefulWidget
{
  const MyApp( { super.key } );

  @override
  State< MyApp > createState() => _MyAppState();
}

class _MyAppState extends State< MyApp >
{
  @override
  void initState() {
    super.initState();
    AppRouter.configureRoutes();
  }

  @override
  Widget build( BuildContext context )
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      title: 'Personal Portfolio',
      theme: AppTheme.darkTheme,

      initialRoute: '/home',
      onGenerateRoute: AppRouter.router.generator,
    );
  }
}
