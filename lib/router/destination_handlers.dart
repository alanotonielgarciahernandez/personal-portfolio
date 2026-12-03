// landing_handlers.dart
// Handlers for landing page routes.

// Import Fluro.
import 'package:fluro/fluro.dart';

// Import views.
import 'package:personal_portfolio/interface/views/views.dart';


class DestinationHandlers
{
  static Handler projects = Handler(
    handlerFunc: ( context, params )
    {
      return const ProjectsView();
    }
  );

  static Handler certificates = Handler(
    handlerFunc: ( context, params )
    {
      return const CertificatesView();
    }
  );
}
