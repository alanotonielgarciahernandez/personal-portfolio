// search_button.dart
// Search button widget used in projects and certificates screen.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

class SearchButton extends StatelessWidget
{
  const SearchButton( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return FloatingActionButton(
      onPressed: () {
        // Handle search button press
      },
      child: const Icon( Icons.search ),
    );
  }
}