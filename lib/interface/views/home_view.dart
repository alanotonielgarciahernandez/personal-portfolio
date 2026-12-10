// home_view.dart
// Intro screen for the app.

// Import Flutter packages.
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

// Import Provider.
import 'package:provider/provider.dart';
import 'package:personal_portfolio/providers/landing_page_provider.dart';

// Import models.
import 'package:personal_portfolio/models/profile_model.dart';

// Import HTML extensions.
import 'package:personal_portfolio/helpers/html_extensions.dart';


class HomeView extends StatelessWidget
{
  const HomeView( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return Stack(
      children:
      [
        // Portfolio logo.
        const Positioned(
          top: 28.0,
          left: 28.0,

          child: Image(
            image: AssetImage( 'assets/logo.png' ),
            width: 120.0,
          ),
        ),

        // Name, role, pitch, and links.
        Center(
          child: _Intro(),
        ),

        // Scroll down to projects.
        Align(
          alignment: Alignment.bottomCenter,

          child: Padding(
            padding: const EdgeInsets.only( bottom: 24.0 ),

            child: IconButton(
              tooltip: 'Projects',
              onPressed: () => context.read< LandingPageProvider >().goTo( 1 ),

              icon: const Icon(
                Icons.keyboard_double_arrow_down_rounded,
                size: 48.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Intro extends StatelessWidget
{
  @override
  Widget build( BuildContext context )
  {
    final profile = Profile();

    final width = MediaQuery.sizeOf( context ).width;


    return Column(
      mainAxisSize: MainAxisSize.min,
      children:
      [
        // Name.
        Text(
          profile.name,
          textAlign: TextAlign.center,
    
          style: TextStyle(
            fontSize: width < 700.0 ? 32.0 : 44.0,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.6,
            height: 1.15,
          ),
        ),

        const SizedBox( height: 10.0 ),

        // Role.
        Text(
          profile.role,
          textAlign: TextAlign.center,
    
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w500,
            height: 1.3,
            color: Colors.white.withValues( alpha: 0.72 ),
          ),
        ),

        const SizedBox( height: 20.0 ),

        // Pitch.
        Text(
          profile.pitch,
          textAlign: TextAlign.center,
    
          style: TextStyle(
            fontSize: 16.0,
            height: 1.6,
            color: Colors.white.withValues( alpha: 0.72 ),
          ),
        ),

        const SizedBox( height: 28.0 ),
        
        // Links.
        _Links( profile: profile ),
      ],
    );
  }
}

class _Links extends StatelessWidget
{
  final Profile profile;

  const _Links( { required this.profile } );

  @override
  Widget build( BuildContext context )
  {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16.0,
      runSpacing: 16.0,

      children:
      [
        _LinkButton(
          label: 'GitHub',
          url: profile.github,
          iconAsset: 'assets/icons/github.svg',
        ),
        _LinkButton(
          label: 'Email',
          url: 'mailto:${ profile.email }',
          iconAsset: 'assets/icons/email.svg',
        ),
        _LinkButton(
          label: 'Resume',
          url: profile.resume,
          iconAsset: 'assets/icons/resume.svg',
        ),
      ],
    );
  }
}

class _LinkButton extends StatelessWidget {
  final String label;
  final String url;
  final String iconAsset;

  const _LinkButton(
    {
      required this.label,
      required this.url,
      required this.iconAsset,
    }
  );

  @override
  Widget build( BuildContext context ) {
    return OutlinedButton.icon(
      onPressed: () => openInNewTab( url ),

      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        minimumSize: const Size( 148.0, 64.0 ),
        padding: const EdgeInsets.symmetric( horizontal: 28.0, vertical: 18.0 ),
        side: BorderSide( color: Colors.white.withValues( alpha: 0.28 ) ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular( 10.0 ),
        ),
        textStyle: const TextStyle( fontSize: 18.0, fontWeight: FontWeight.w600 ),
      ),

      icon: SvgPicture.asset( iconAsset, width: 26.0, height: 26.0 ),
      label: Text( label ),
    );
  }
}
