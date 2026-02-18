
import 'package:flutter/material.dart';
import 'package:forensic_evidences_using_blockchain/design/ui/login.dart';
import 'package:forensic_evidences_using_blockchain/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'IP configuration'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  TextEditingController ipController = new TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[

            Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                controller: ipController,
                decoration: InputDecoration(border: OutlineInputBorder(),label: Text("ip")),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                sendata();
              },
              child: Text("Connect"),
            ),

          ],
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }

  void sendata() async {
    String ip = ipController.text;
    SharedPreferences sh = await SharedPreferences.getInstance();
    sh.setString("url", "http://" + ip + ":8000");
    sh.setString("img_url", "http://" + ip + ":8000");

    Navigator.push(context, MaterialPageRoute(
      builder: (context) => Login(),));
  }
  String? validateip(String value){
    if(value.isEmpty) {
      return 'please enter a IP';
    }
    return null;
  }

}