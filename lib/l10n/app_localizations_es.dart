// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get role => 'Desarrollador Web';

  @override
  String get pitch =>
      'Diseño y lanzo aplicaciones web y las API que las respaldan.\nLos proyectos que se muestran aquí son programas que he creado, he puesto en marcha y puedo explicar paso a paso a partir del repositorio.';

  @override
  String get home_resume_button_text => 'Currículum';

  @override
  String get home_projects_button_tooltip => 'Proyectos';

  @override
  String get projects_home_button_text => 'Inicio';

  @override
  String get projects_return_to_home_text => 'Volver al Inicio';

  @override
  String get projects_certificates_button_text => 'Certificados';

  @override
  String get projects_problem => 'Problema';

  @override
  String get projects_built => 'Lo que construí';

  @override
  String get projects_decisions => 'Decisiones';

  @override
  String get projects_outcome => 'Resultado';

  @override
  String get projects_related_course => 'Curso relacionado';

  @override
  String get projects_related_courses => 'Cursos relacionados';

  @override
  String get project_personal_projects_title => 'Personal Projects';

  @override
  String get project_personal_projects_summary =>
      'Aplicación web similar a GitHub para navegar el código fuente de proyectos personales.';

  @override
  String get project_personal_projects_problem =>
      'Un proyecto debe ser navegable en un solo lugar: su árbol, sus archivos, sus commits, sus issues, y una descarga de cualquier punto en su historia.';

  @override
  String get project_personal_projects_built =>
      'El frontend React navega árboles de repositorios, previsualiza archivos, compara commits, rastrea issues, y descarga un proyecto en cualquier punto en su historia. Una API Go, construida con Gin y GraphQL, almacena metadatos de proyecto en MongoDB y lee los repositorios en disco a través de libgit2.';

  @override
  String get project_personal_projects_decisions =>
      'React para el frontend.\nGo, Gin, y GraphQL para la API.\nMongoDB para metadatos de proyecto, y libgit2 para los repositorios en disco.';

  @override
  String get project_personal_projects_outcome =>
      'La aplicación está bajo mantenimiento y no está disponible para el público. El cliente React y la API Go tienen cada uno su código fuente disponible en GitHub.';

  @override
  String get project_personal_portfolio_title => 'Personal Portfolio';

  @override
  String get project_personal_portfolio_summary =>
      'Sitio web de portafolio para mostrar proyectos personales y certificados de manera limpia, rápida y organizada.';

  @override
  String get project_personal_portfolio_problem =>
      'Un sitio web de portafolio debe mostrar proyectos personales y certificados de manera limpia, rápida y organizada.';

  @override
  String get project_personal_portfolio_built =>
      'El sitio web se construye con Flutter y Dart, y usa la biblioteca Material UI para la interfaz de usuario.';

  @override
  String get project_personal_portfolio_decisions =>
      'Flutter y Dart para el sitio web.';

  @override
  String get project_personal_portfolio_outcome =>
      'El sitio web está publicado, recibiendo actualizaciones regulares y mantenimiento. Su código fuente está disponible en GitHub.';

  @override
  String get project_pass_the_bomb_idea_title => 'Pass the Bomb Idea';

  @override
  String get project_pass_the_bomb_idea_summary =>
      'Experiencia Roblox inspirada en la experiencia ya existente de Pass the Bomb.';

  @override
  String get project_pass_the_bomb_idea_problem =>
      'La ronda necesita una bomba que los jugadores pasen por contacto, cuando un jugador muere se elimina de la ronda, y un mapa que se reduce cuando pocos jugadores quedan.';

  @override
  String get project_pass_the_bomb_idea_built =>
      'Un jugador lleva una bomba que puede ser pasada por contacto. Los jugadores que mueren son eliminados, y el último en sobrevivir gana. Cuando pocos jugadores quedan, la muerte súbita encoge el mapa.';

  @override
  String get project_pass_the_bomb_idea_decisions =>
      'La lógica de la ronda, la bomba y el mapa se divide en módulos Luau versionados con Rojo.';

  @override
  String get project_pass_the_bomb_idea_outcome =>
      'La experiencia está publicada en Roblox, y su código fuente en Luau está disponible en GitHub.';

  @override
  String get project_tower_of_hell_idea_title => 'Tower of Hell Idea';

  @override
  String get project_tower_of_hell_idea_summary =>
      'Experiencia Roblox inspirada en la experiencia ya existente de Tower of Hell.';

  @override
  String get project_tower_of_hell_idea_problem =>
      'La ronda necesita una torre de secciones aleatorias, un temporizador, y un retorno al lobby cuando el tiempo termina.';

  @override
  String get project_tower_of_hell_idea_built =>
      'La torre se construye apilando secciones aleatorias, y los jugadores deben llegar al tope antes de que el temporizador llegue a cero para ganar puntos. Cuando el tiempo termina, todos regresan al lobby y se genera una nueva torre.';

  @override
  String get project_tower_of_hell_idea_decisions =>
      'La lógica de la ronda, la torre y el temporizador se divide en módulos Luau versionados con Rojo.';

  @override
  String get project_tower_of_hell_idea_outcome =>
      'La experiencia está publicada en Roblox, y su código fuente en Luau está disponible en GitHub.';

  @override
  String get certificates_title => 'Certificados';

  @override
  String get certificates_close_button_tooltip => 'Cerrar';

  @override
  String get certificates_view_certificate_button_text => 'Ver Certificado';

  @override
  String get certificate_aprende_go_title => 'Aprende Lenguaje Go desde Cero';

  @override
  String get certificate_aprende_go_summary =>
      'Go desde cero a producción.\n\nEl curso cubre sintaxis, paquetes, estructuras, interfaces, manejo de errores, goroutines, y canales.\n\nFinalmente, construye Twittor, una API REST similar a Twitter con MongoDB, autenticación JWT, subida de imágenes, y despliegue en AWS Lambda, S3, Secrets Manager, y API Gateway.';
}
