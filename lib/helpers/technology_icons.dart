// technology_icons.dart
// Simple Icons slugs for technology names.

/// Slug for a technology name, when Simple Icons has that mark.
String? technologySlug( String technology )
{
  const slugs =
  {
    'React': 'react',
    'JavaScript': 'javascript',
    'Go': 'go',
    'GraphQL': 'graphql',
    'MongoDB': 'mongodb',
    'Roblox Studio': 'robloxstudio',
    'Lua': 'lua',
    'Flutter': 'flutter',
    'Dart': 'dart',
  };

  return slugs[ technology ];
}
