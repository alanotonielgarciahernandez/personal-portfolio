// project_card.dart
// Project card widget for the app.

// Import Flutter packages.
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

// Import widgets.
import 'package:personal_portfolio/widgets/portfolio_card.dart';

class ProjectCard extends StatelessWidget
{
  const ProjectCard(
    {
      super.key,
      required this.item,
    }
  );

  final Map< String, dynamic > item;

  @override
  Widget build( BuildContext context )
  {
    final technologies = ( item[ 'technologies' ] as List< dynamic >? ?? [] )
      .map( ( technology ) => technology.toString() )
      .where( ( technology ) => technology.isNotEmpty )
      .toList();

    final buttons = ( item[ 'buttons' ] as List< dynamic >? ?? [] )
      .whereType< Map >()
      .map(
        ( button ) => PortfolioLink(
          url: button[ 'url' ]?.toString() ?? '',
          message: button[ 'message' ]?.toString() ?? '',
        ),
      )
      .where( ( button ) => button.message.isNotEmpty )
      .toList();

    final images = ( item[ 'images' ] as List< dynamic >? ?? [] )
      .map( ( image ) => image.toString() )
      .where( ( image ) => image.isNotEmpty )
      .toList();

    final image = item[ 'image' ] as String? ?? '';

    if ( images.isEmpty && image.isNotEmpty )
    {
      images.add( image );
    }

    return PortfolioCard(
      images: images,
      title: item[ 'title' ] as String? ?? '',
      description: item[ 'description' ] as String? ?? '',
      buttons: buttons,
      details: technologies.isEmpty ? null : _TechnologyBadges( technologies: technologies ),
    );
  }
}

class _TechnologyBadges extends StatelessWidget
{
  const _TechnologyBadges( { required this.technologies } );

  final List< String > technologies;

  @override
  Widget build( BuildContext context )
  {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,

      children:
      [
        for ( final technology in technologies )
          _TechnologyBadge( technology: technology ),
      ],
    );
  }
}

class _TechnologyBadge extends StatelessWidget
{
  const _TechnologyBadge( { required this.technology } );

  final String technology;

  @override
  Widget build( BuildContext context )
  {
    final slug = technology.toLowerCase().replaceAll( ' ', '' );

    return Container(
      padding: const EdgeInsets.symmetric( horizontal: 10.0, vertical: 6.0 ),

      decoration: BoxDecoration(
        color: Colors.white.withValues( alpha: 0.06 ),
        borderRadius: BorderRadius.circular( 999.0 ),
        border: Border.all(
          color: Colors.white.withValues( alpha: 0.16 ),
        ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6.0,

        children:
        [
          SvgPicture.network(
            'https://cdn.simpleicons.org/$slug',
            width: 14.0,
            height: 14.0,
            placeholderBuilder: ( context ) => const SizedBox( width: 14.0, height: 14.0 ),
            errorBuilder: ( context, error, stackTrace ) => const SizedBox.shrink(),
          ),

          Text(
            technology,
            style: TextStyle(
              fontSize: 12.0,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues( alpha: 0.86 ),
            ),
          ),
        ],
      ),
    );
  }
}
