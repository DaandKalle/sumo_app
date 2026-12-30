import 'package:material_ui/material_ui.dart';

class DriverPage extends StatefulWidget{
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
        child: ElevatedButton(onPressed: (){
          setState(() {
            //flips this 
            isSharing = !isSharing;
          });
        }, child: Text(isSharing?'Stop':'Start')),
      ),
    );

  }

}