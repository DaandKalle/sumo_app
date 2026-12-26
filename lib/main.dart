import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Sumo DR'),
    );
  }
}
//for stateless widgets
//the create state runs only once when teh app is opened and the build runs everytime something is changed
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
//for stateful widgets
class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String? selected;//string is the data type ,? means can be null,selected is the name
  
  List<String> junction = ["Dargah","Rainawari","KhanyarChowk","Dalgate","ExchangeLC","Iqbal park","Rawalpora","sopore mandi"];

  Map<String, List<String>> vehicles = {
  "Dargah": ["Sumo JK01 0001", "Red bus JK01 0002"],
  "Rainawari": ["Sumo JK01 0003", "Sumo JK01 0004", "Red bus JK01 0005"],
  "KhanyarChowk": ["Sumo JK01 0006"],
  "Dalgate": ["Red bus JK01 0007", "Sumo JK01 0008"],
  "ExchangeLC": ["Yeahya ki thar", "Sumo JK01 0010", "Red bus JK01 0011"],
  "Iqbal park": ["Sumo JK01 0012", "Red bus JK01 0013"],
  "Rawalpora": ["Sumo JK01 0014","Ola electric scooty"],
  "sopore mandi": ["Billi jan express"],
};

  void _incrementCounter() {
    setState(() {
    
      //what im doing here is that i am keep the max no of junctions to 4 so everytime 
      //junction runs to 5 it returns to zero 
      //this is trial for now //
      if (_counter == 7){
        _counter = 0;
      }
      else{
      _counter++;
    }});

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),




      body: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .start,
          //THe mainaxis size min makes sure that the children take only the size they need
          children: [
          for (var j in junction)...[
              InkWell(
                onTap: () { ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(j)));//this part adds the scafflod,
                setState(() {
                  selected = j;
                });

                //this part of code is used to referecene and then push the data in this page to the next
                Navigator.push(context, MaterialPageRoute(builder: (context)=>VehiclesPage(junction: j,vehiclenames: vehicles[j]??[])));
                },
                child: Row(mainAxisSize: MainAxisSize.min,crossAxisAlignment: CrossAxisAlignment.start,children: [Icon(Icons.circle,color: j == selected? Colors.red:null), Text(j)])),
              if(j !=junction.last)const Icon(Icons.arrow_downward),
              
              
            ],//for
            
          ],//children
        ),
      ),
      
   
      
      
      
      
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'New Location',
        child: const Icon(Icons.add),
      ),
    );
  }
}
/*
class Driverpage extends StatefulWidget{
  @override
  State<Driverpage> createState()=>_DriverPageState();
}*/
class VehiclesPage extends StatelessWidget{

  final String junction;
  final List<String> vehiclenames; 
  //this .junction means this page will oopen only when we  pass a junction value and that is stored in the junction value above.
  const VehiclesPage({required this.junction,required this.vehiclenames});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Vehicles available at $junction'),
      ),
      /*
      body: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .start,
          //THe mainaxis size min makes sure that the children take only the size they need
          children: [
          for (var j in junction)...[
              InkWell(
                onTap: () { ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(j)));//this part adds the scafflod,
                setState(() {
                  selected = j;
                });
      */ 
      body: Align(alignment: Alignment.centerLeft,
      child: Column(children: [
        if (vehiclenames.isEmpty)Text('No vehicles available'),
        for(final v in vehiclenames)
          Text(v)],),)
    );
  }
} 

//this is for the second push to check if it works 
