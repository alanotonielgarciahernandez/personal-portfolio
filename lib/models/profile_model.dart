// profile_model.dart
// Intro content model.

// Intro content model.
class Profile
{
  // Name shown as text on the intro.
  final String name;

  // Role shown under the name.
  final String role;

  // Two sentences under the role.
  final String pitch;

  // GitHub profile URL.
  final String github;

  // Email address for the contact button.
  final String email;

  // Resume URL for the resume button.
  final String resume;

  Profile(
    {
      this.name = 'Alan Otoniel García Hernández',
      this.role = 'Web Developer',
      this.pitch = 'I design and ship web applications and the APIs behind them.\nThe projects here are software I built, ran, and can walk through from the repository.',
      this.github = 'https://github.com/alanotonielgarciahernandez',
      this.email = 'alanotonielgarciahernandez@protonmail.com',
      this.resume = 'https://alanotonielgarciahernandez.com/cv',
    }
  );
}
