import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Sumo Login'),
      ),
      body: Center(
        
        child: Column(
          children: [
            ElevatedButton(onPressed: (){}, child: Text('Driver')),
            ElevatedButton(onPressed: (){}, child: Text('Passenger'))
          ],
        ),

      ),
    );
  }
}