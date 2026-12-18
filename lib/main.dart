// main.dart
// Run application.

// Import Flutter web plugins.
import 'package:flutter_web_plugins/url_strategy.dart';

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

// Import Provider.
import 'package:provider/provider.dart';
import 'package:personal_portfolio/providers/landing_page_provider.dart';

// Import Localization.
import 'package:personal_portfolio/l10n/app_localizations.dart';

// Import models.
import 'package:personal_portfolio/models/profile_model.dart';

// Import App Router.
import 'package:personal_portfolio/router/router.dart';

// Import App Theme.
import 'package:personal_portfolio/theme/app_theme.dart';


void main()
{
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
      providers:
      [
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
  void initState()
  {
    super.initState();
    AppRouter.configureRoutes();
  }

  @override
  Widget build( BuildContext context )
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      title: Profile().name,
      theme: AppTheme.darkTheme,
      
      // Localization.
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,

      onGenerateRoute: AppRouter.router.generator,
      onGenerateInitialRoutes: ( String route )
      {
        return [
          AppRouter.router.generator( RouteSettings( name: route ) )!,
        ];
      },
    );
  }
}
