import 'package:material_ui/material_ui.dart';

class VehiclesPage extends StatefulWidget {
  final String junction;
  final List<String> vehiclenames;
//whenever the vehicles page is called, it basically requires two things. It should get the junction name and it should get the vehicle's name.

//const means the page can be built once, ahead of time, and reused, as long as everything passed in is fixed and known in advance. 
  const VehiclesPage({required this.junction, required this.vehiclenames});

  @override
  State<VehiclesPage> createState() => _VehiclesPageState();
}

class _VehiclesPageState extends State<VehiclesPage> {
  //? means it is allowed to be empty
  String? selectedVehicle;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Vehicles available at ${widget.junction}'),
      ),
      body: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          children: [
            if (widget.vehiclenames.isEmpty) Text('No vehicles available'),
            for (final v in widget.vehiclenames) ListTile(title: Text(v),onTap: (){setState(() {
              selectedVehicle = v;
            });},),
            if(selectedVehicle != null)Text('Selected: $selectedVehicle'),
          ],
        ),
      ),
    );
  }
}