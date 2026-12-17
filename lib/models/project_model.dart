// project_model.dart
// Project content loaded from assets/projects/projects.json.

/// Project content loaded from assets/projects/projects.json.
class Project
{
  // ID of the project.
  final String id;

  // Role of the project.
  final String role;

  // Status of the project.
  final String status;

  // Year of the project.
  final String? year;

  // Technologies of the project.
  final List< String > technologies;

  // Logo path of the project.
  final String? logoPath;

  // Images of the project.
  final List< String > imagePaths;
  
  // Links of the project.
  final List< ProjectLink > links;

  // Certificate IDs of the project.
  final List< String > certificateIds;

  Project(
    {
      required this.id,
      required this.role,
      required this.status,
      required this.year,
      required this.technologies,
      required this.logoPath,
      required this.imagePaths,
      required this.certificateIds,
      required this.links,
    }
  );

  /// Reads one project object.
  factory Project.fromJson( Map< String, dynamic > json )
  {
    return Project(
      id: json[ 'id' ] as String,
      role: json[ 'role' ] as String,
      status: json[ 'status' ] as String,
      year: json[ 'year' ] as String?,
      technologies: ( json[ 'technologies' ] as List< dynamic > ).cast< String >(),
      logoPath: json[ 'logoPath' ] as String?,
      imagePaths: ( json[ 'imagePaths' ] as List< dynamic > ).cast< String >(),
      certificateIds: ( json[ 'certificateIds' ] as List< dynamic > ).cast< String >(),

      links: ( json[ 'links' ] as List< dynamic > )
        .map( ( link ) => ProjectLink.fromJson( link as Map< String, dynamic > ) )
        .toList(),
    );
  }
}

class ProjectLink
{
  // URL of the link.
  final String url;

  // Message of the link.
  final String message;

  ProjectLink(
    {
      required this.url,
      required this.message,
    }
  );

  /// Reads one project link object.
  factory ProjectLink.fromJson( Map< String, dynamic > json )
  {
    return ProjectLink(
      url: json[ 'url' ] as String,
      message: json[ 'message' ] as String,
    );
  }
}
