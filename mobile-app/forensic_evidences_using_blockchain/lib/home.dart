

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:forensic_evidences_using_blockchain/change_password.dart';
import 'package:forensic_evidences_using_blockchain/design/ui/login.dart';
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
      home: const HomeDesign(title: 'Home'),
    );
  }
}

class HomeDesign extends StatefulWidget {
  const HomeDesign({super.key, required this.title});

  final String title;

  @override
  State<HomeDesign> createState() => _HomeDesignState();
}

class _HomeDesignState extends State<HomeDesign> {
  String name_="";
  String place_="";
  String pin_="";
  String phone_="";
  String email_="";
  String gender_="";
  String aadhar_no_="";
  String qualification_="";
  String photo_="";


  _HomeDesignState() {
_send_data();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));

        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 18, 82, 98),
          title: Text(widget.title),
        ),
        body: Column(
          children: [
            // Top part with Image and User Info in a Row
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height / 3.5, // Top half of the screen
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 18, 82, 98),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage(photo_),
                      ),
                      SizedBox(width: 7),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name_,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            email_,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),

                          SizedBox(height: 8),
                          Text(
                            phone_,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                
                ],
              ),
            ),

            // Bottom part with Cards
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(19.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 19,
                  mainAxisSpacing: 9,
                  children: [
                    _buildCard(
                      context,
                      'View Profile',
                      Icons.person,
                      ViewProfilePage(title: 'Profile'),
                    ),
                    _buildCard(
                      context,
                      'View Crime',
                      Icons.person_pin_outlined,
                      ViewCrime(title: 'View Crime'),
                    ),

                    _buildCard(
                      context,
                      'Change Password',
                      Icons.password,
                      MyChangePassword(),
                    ),

                    _buildCard(
                      context,
                      'Logout',
                      Icons.logout,
                      null, // Add logout functionality here
                    ),
                   
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, String title, IconData icon, Widget? destination) {
    return Card(
      color: Color.fromARGB(255, 18, 82, 98),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          if (destination != null) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => destination),
            );
          } else {
            _logout(context);
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 50),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  void _logout(BuildContext context) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    await sh.clear();
    Fluttertoast.showToast(msg: 'Logged out successfully');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Login()), // Assuming you have a LoginScreen widget
    );
  }


  void _send_data() async{



    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();

    final urls = Uri.parse('$url/myapp/flut_viewprofile/');
    try {
      final response = await http.post(urls, body: {
        'lid':lid



      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status=='ok') {
          String name=jsonDecode(response.body)['name'].toString();
          String place=jsonDecode(response.body)['place'].toString();
          String pin=jsonDecode(response.body)['pin'].toString();
          String phone=jsonDecode(response.body)['phone'].toString();
          String email=jsonDecode(response.body)['email'].toString();
          String gender=jsonDecode(response.body)['gender'].toString();
          String aadhar_no=jsonDecode(response.body)['aadhar_no'].toString();
          String qualification=jsonDecode(response.body)['qualification'].toString();
          String photo=sh.getString('img_url').toString()+jsonDecode(response.body)['photo'].toString();

          setState(() {

            name_= name;
            place_= place;
            pin_= pin;
            phone_= phone;
            email_= email;
            gender_= gender;
            aadhar_no_= aadhar_no;
            qualification_= qualification;
            photo_= photo;
          });





        }else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      }
      else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    }
    catch (e){
      Fluttertoast.showToast(msg: e.toString());
    }
  }



}

