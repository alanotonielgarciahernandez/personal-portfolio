import 'package:material_ui/material_ui.dart';

class ClickableCard extends StatelessWidget {
  const ClickableCard({super.key});

  void _onCardTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Card tapped!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // InkWell provides ripple effect
      onTap: () => _onCardTap(context),
      borderRadius: BorderRadius.circular(12),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Tap Me!',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
