// side_nav.dart
// Vertical navigation for the three landing views.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

// Import Providers.
import 'package:provider/provider.dart';
import 'package:personal_portfolio/providers/landing_page_provider.dart';


// Import Helpers.
import 'package:personal_portfolio/helpers/string_extensions.dart';

class SideNav extends StatelessWidget
{
  const SideNav( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    final pageProvider = context.watch< LandingPageProvider >();
    final pages = pageProvider.pages;
    final currentIndex = pageProvider.currentIndex;

    return Padding(
      padding: const EdgeInsets.only( left: 12.0 ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children:
        [
          for ( var index = 0; index < pages.length; index++ )
            _NavButton(
              label: pages[ index ].capitalize(),
              selected: index == currentIndex,
              onPressed: () => pageProvider.goTo( index ),
            ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget
{
  const _NavButton(
    {
      required this.label,
      required this.selected,
      required this.onPressed,
    }
  );

  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build( BuildContext context )
  {
    final color = selected ? Colors.white : Colors.white60;

    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: Colors.transparent,
        foregroundColor: color,
      ),
      onPressed: onPressed,

      child: Text( label ),
    );
  }
}
