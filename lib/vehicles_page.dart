import 'package:material_ui/material_ui.dart';

class VehiclesPage extends StatelessWidget {
  final String junction;
  final List<String> vehiclenames;

  const VehiclesPage({required this.junction, required this.vehiclenames});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Vehicles available at $junction'),
      ),
      body: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          children: [
            if (vehiclenames.isEmpty) Text('No vehicles available'),
            for (final v in vehiclenames) Text(v),
          ],
        ),
      ),
    );
  }
}