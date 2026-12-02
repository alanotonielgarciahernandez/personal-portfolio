// app.dart
// Landing page for the app.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

import 'package:personal_portfolio/interface/layouts/main_layout.dart';

class App extends StatelessWidget
{
  const App( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return MainLayout();
  }
}
