
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:forensic_evidences_using_blockchain/change_password.dart';
import 'package:forensic_evidences_using_blockchain/design/ui/login.dart';
import 'package:forensic_evidences_using_blockchain/login.dart';
import 'package:forensic_evidences_using_blockchain/view_crime.dart';
import 'package:forensic_evidences_using_blockchain/view_profile.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const HomeNew());
}

class HomeNew extends StatelessWidget {
  const HomeNew({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const HomeNewPage(title: 'Home'),
    );
  }
}

class HomeNewPage extends StatefulWidget {
  const HomeNewPage({super.key, required this.title});

  final String title;

  @override
  State<HomeNewPage> createState() => _HomeNewPageState();
}

class _HomeNewPageState extends State<HomeNewPage> {



  @override
  Widget build(BuildContext context) {

    return WillPopScope(
      onWillPop: () async{
        Navigator.push(context, MaterialPageRoute(
          builder: (context) => Login(),));

        return true;
        },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 18, 82, 98),

          title: Text(widget.title),
        ),

        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
               DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 18, 82, 98),
                ),
                child:
                Column(children: [

                  Text(
                    'CliniSync',
                    style: TextStyle(fontSize: 20,color: Colors.white),

                  ),
                  // CircleAvatar(radius: 29,backgroundImage: NetworkImage(uphoto_)),
                  // Text(uname_,style: TextStyle(color: Colors.white)),
                  // Text(email_,style: TextStyle(color: Colors.white)),



                ])


                ,
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: const Text('Home'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomeNew(),));
                },
              ),

              ListTile(
                leading: Icon(Icons.person),
                title: const Text('profile'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ViewProfilePage(title: '',),));
                },
              ),

              ListTile(
                leading: Icon(Icons.file_open),
                title: const Text('Crimes'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ViewCrime(title: '',),));
                },
              ),

              ListTile(
                leading: Icon(Icons.password),
                title: const Text('Change password'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePassword(title: '',),));
                },
              ),



              ListTile(
                leading: Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
                },
              ),


            ],
          ),
        ),





      ),
    );
  }


}
