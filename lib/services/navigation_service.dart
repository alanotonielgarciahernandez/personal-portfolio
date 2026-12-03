// navigation_service.dart
// Service for navigating between views.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';


class NavigationService
{
  static GlobalKey< NavigatorState > navigatorKey = GlobalKey< NavigatorState >();

  static Future<Object?>? navigateTo( String routeName )
  {
    return navigatorKey.currentState?.pushNamed( routeName );
  }

  static Future<Object?>? replaceTo( String routeName )
  {
    return navigatorKey.currentState?.pushReplacementNamed( routeName );
  }
}