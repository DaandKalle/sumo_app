import 'package:material_ui/material_ui.dart';
import 'vehicles_page.dart';
import 'home_page.dart';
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
      home: const HomePage(),
    );
  }
}
//for stateless widgets
//the create state runs only once when teh app is opened and the build runs everytime something is changed

/*
class Driverpage extends StatefulWidget{
  @override
  State<Driverpage> createState()=>_DriverPageState();
}*/
