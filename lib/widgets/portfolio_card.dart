// portfolio_card.dart
// Shared frame for project and certificate cards.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';
import 'package:universal_html/html.dart' as html;

// Import app theme.
import 'package:personal_portfolio/theme/app_theme.dart';

// Import widgets.
import 'package:personal_portfolio/widgets/image_carousel.dart';

class PortfolioLink
{
  const PortfolioLink(
    {
      required this.url,
      required this.message,
    }
  );

  final String url;
  final String message;
}

class PortfolioCard extends StatefulWidget
{
  const PortfolioCard(
    {
      super.key,
      this.image = '',
      this.images = const [],
      required this.title,
      required this.description,
      this.buttons = const [],
      this.details,
    }
  );

  final String image;
  final List< String > images;
  final String title;
  final String description;
  final List< PortfolioLink > buttons;
  final Widget? details;

  @override
  State< PortfolioCard > createState() => _PortfolioCardState();
}

class _PortfolioCardState extends State< PortfolioCard >
{
  bool _hovered = false;

  @override
  Widget build( BuildContext context )
  {
    return MouseRegion(
      onEnter: ( _ ) => setState( () => _hovered = true ),
      onExit: ( _ ) => setState( () => _hovered = false ),

      child: AnimatedContainer(
        duration: const Duration( milliseconds: 180 ),
        curve: Curves.easeOut,
        margin: const EdgeInsets.symmetric( vertical: 8.0 ),
        padding: const EdgeInsets.all( 28.0 ),

        decoration: BoxDecoration(
          color: Colors.white.withValues( alpha: _hovered ? 0.06 : 0.04 ),
          borderRadius: BorderRadius.circular( 20.0 ),
          border: Border.all(
            color: Colors.white.withValues( alpha: _hovered ? 0.16 : 0.08 ),
          ),
        ),

        child: Row(
          spacing: 32.0,
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children:
          [
            Expanded(
              flex: 5,
              child: widget.images.isNotEmpty
                ? ImageCarousel( images: widget.images )
                : _CardImage( image: widget.image ),
            ),

            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children:
                [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 28.0,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.4,
                      height: 1.2,
                    ),
                  ),

                  if ( widget.details != null ) ...
                  [
                    const SizedBox( height: 14.0 ),
                    widget.details!,
                  ],

                  const SizedBox( height: 16.0 ),

                  Expanded(
                    child: Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: 15.0,
                        height: 1.6,
                        color: Colors.white.withValues( alpha: 0.72 ),
                      ),
                    ),
                  ),

                  if ( widget.buttons.isNotEmpty ) ...
                  [
                    const SizedBox( height: 24.0 ),

                    Wrap(
                      spacing: 12.0,
                      runSpacing: 12.0,

                      children:
                      [
                        for ( final button in widget.buttons )
                          FilledButton.icon(
                            onPressed: button.url.isEmpty
                              ? null
                              : () => html.window.open( button.url, '_blank' ),

                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.primary,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: Colors.white10,
                              padding: const EdgeInsets.symmetric( horizontal: 18.0, vertical: 14.0 ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular( 10.0 ),
                              ),
                              textStyle: const TextStyle( fontSize: 14.0, fontWeight: FontWeight.w600 ),
                            ),

                            icon: const Icon( Icons.open_in_new_rounded, size: 18.0 ),
                            label: Text( button.message ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardImage extends StatelessWidget
{
  const _CardImage( { required this.image } );

  final String image;

  @override
  Widget build( BuildContext context )
  {
    return ClipRRect(
      borderRadius: BorderRadius.circular( 14.0 ),

      child: ColoredBox(
        color: Colors.black.withValues( alpha: 0.28 ),

        child: image.isEmpty
          ? const SizedBox.expand()
          : Image.asset(
              image,
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: ( context, error, stackTrace ) => const SizedBox.expand(),
            ),
      ),
    );
  }
}
