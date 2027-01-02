import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';

class DriverPage extends StatefulWidget{
  const DriverPage({super.key});

  @override
  State<DriverPage> createState()=> _DriverPageState();

} 

class _DriverPageState extends State<DriverPage>{
  //this shows if the driver is sharing his gps location

  bool isSharing = false;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Driver Details'),
      ),
      body: Center(
        child: ElevatedButton(onPressed: ()async{
          await Geolocator.requestPermission();
          setState(() {
            //flips this 
            isSharing = !isSharing;
          });
        }, child: Text(isSharing?'Stop':'Start')),
      ),
    );

  }

}