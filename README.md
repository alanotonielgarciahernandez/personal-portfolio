<div align="center">
  <img src="./logo.svg" alt="Personal Portfolio" height="100">

  # Personal Portfolio

  **Flutter web portfolio with a vertical landing page for projects and certificates.**  
  **Portafolio web en Flutter con una página de aterrizaje vertical para proyectos y certificados.**

  [ ![ Live Demo ]( https://img.shields.io/badge/Live_Demo-Visit_Site-brightgreen?style=flat-square&logo=safari ) ]( https://portfolio.alanotonielgarciahernandez.com )
  [ ![ Flutter ]( https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white ) ]( https://flutter.dev/ )
  [ ![ Dart ]( https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white ) ]( https://dart.dev/ )
  [ ![ License: MIT ]( https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square ) ]( https://opensource.org/licenses/MIT )
</div>

---

## Demo / Demostración

**Live / En vivo:** [ https://portfolio.alanotonielgarciahernandez.com ]( https://portfolio.alanotonielgarciahernandez.com )

<!-- Add screenshots -->
![ Home ]( ./docs/screenshots/home.png )
![ Projects ]( ./docs/screenshots/projects.png )
![ Certificates ]( ./docs/screenshots/certificates.png )

## What it does / Qué hace

- Home screen with a full-page background and the portfolio logo.  
  *Pantalla de inicio con un fondo a página completa y el logo del portafolio.*

- Featured projects shown in a grid.  
  *Proyectos destacados mostrados en una cuadrícula.*

- Certified courses shown in a grid.  
  *Cursos certificados mostrados en una cuadrícula.*

- Vertical scrolling between home, projects, and certificates, with the URL hash updated as the page changes.  
  *Desplazamiento vertical entre inicio, proyectos y certificados, con el hash de la URL actualizado al cambiar de página.*

## Tech Stack / Tecnologías

- **Language / Lenguaje:** Dart
- **Framework:** Flutter (web)
- **Design library:** material_ui
- **State / Estado:** Provider
- **Routing:** Fluro
- **Web interop:** universal_html

## How to run it / Cómo correrlo

### Requirements / Requisitos

- Flutter SDK with Dart 3.11+
- Chrome (or another device supported by `flutter run`)

### Steps / Pasos

```bash
git clone https://github.com/alanotonielgarciahernandez/personal-portfolio.git
cd personal-portfolio
flutter pub get
flutter run -d chrome
```

## Technical decisions / Decisiones técnicas

- Built with Flutter so the same UI can run on the web and on other Flutter targets.  
  *Construido con Flutter para que la misma interfaz pueda correr en la web y en otros destinos de Flutter.*

- Uses the standalone `material_ui` package instead of the Material library bundled in the Flutter SDK.  
  *Usa el paquete independiente `material_ui` en lugar de la biblioteca Material incluida en el SDK de Flutter.*

- A vertical `PageView` holds the landing sections, and Provider keeps the scroll position in sync with the URL hash.  
  *Un `PageView` vertical contiene las secciones de la página de aterrizaje, y Provider mantiene la posición del scroll sincronizada con el hash de la URL.*

- Fluro defines the landing routes and the routes for an individual project or certificate.  
  *Fluro define las rutas de la página de aterrizaje y las rutas de un proyecto o certificado individual.*

## License / Licencia

MIT
