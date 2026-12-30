import 'package:material_ui/material_ui.dart';
import 'main.dart';
import 'driver_page.dart';
import 'passenger_page.dart';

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
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>DriverPage()));
            }, child: Text('Driver')),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>MyHomePage(title: 'Junctions')));
            }, child: Text('Passenger'))
          ],
        ),

      ),
    );
  }
}