// string_extensions.dart
// Shared string helpers.

/// Capitalizes the first letter of the string.
extension Capitalize on String
{
  String capitalize()
  {
    if ( isEmpty ) return this;
    return '${ this[ 0 ].toUpperCase() }${ substring( 1 ) }';
  }
}
