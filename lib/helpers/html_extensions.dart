// html_extensions.dart
// HTML extensions for the app.

// Import Flutter packages.
import 'package:universal_html/html.dart' as html;

/// Opens a URL in a new tab.
void openInNewTab( String url )
{
  if ( url.isEmpty ) return;

  if ( url.startsWith( 'mailto:' ) )
  {
    html.window.location.href = url;
    return;
  }

  html.window.open( url, '_blank' );
}
