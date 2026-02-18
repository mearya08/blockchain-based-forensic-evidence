import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'home.dart';

void main() {
  runApp(const ViewProfile());
}

class ViewProfile extends StatelessWidget {
  const ViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Profile',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ViewProfilePage(title: 'View Profile'),
    );
  }
}

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key, required this.title});

  final String title;

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage> {

  _ViewProfilePageState()
  {
    _send_data();
  }
  @override
  Widget build(BuildContext context) {



    return WillPopScope(
      onWillPop: () async{
        Navigator.push(context, MaterialPageRoute(
          builder: (context) => HomeDesign(title: "Home"),));
        return true; },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton( ),
          backgroundColor: Color.fromARGB(255, 18, 82, 98),
          title: Text(widget.title),
        ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                // Profile Picture
                Center(
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(photo_),
                  ),
                ),
                SizedBox(height: 16),

                // Name
                Text(
                  name_,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),

                // Location Info
                _buildInfoRow(Icons.location_on, place_),
                _buildInfoRow(Icons.pin_drop, pin_),
                SizedBox(height: 8),

                // Contact Info
                _buildInfoRow(Icons.phone, phone_),
                _buildInfoRow(Icons.email, email_),
                SizedBox(height: 8),

                // Personal Info
                _buildInfoRow(Icons.person, gender_),
                _buildInfoRow(Icons.credit_card, 'Aadhar: $aadhar_no_'),
                _buildInfoRow(Icons.school, qualification_),
              ],
            ),
          )

        // body: SingleChildScrollView(
        //   child: Column(
        //     crossAxisAlignment: CrossAxisAlignment.start,
        //     children: <Widget>[
        //
        //
        //       CircleAvatar(radius: 50,backgroundImage: NetworkImage(photo_),),
        //       Column(
        //         children: [
        //           // Image(image: NetworkImage(photo_),height: 200,width: 200,),
        //           Padding(
        //             padding: EdgeInsets.all(5),
        //             child: Text(name_),
        //           ),
        //           Padding(
        //             padding: EdgeInsets.all(5),
        //             child: Text(place_),
        //           ),
        //           Padding(
        //             padding: EdgeInsets.all(5),
        //             child: Text(pin_),
        //           ),
        //           Padding(
        //             padding: EdgeInsets.all(5),
        //             child: Text(phone_),
        //           ),
        //           Padding(
        //             padding: EdgeInsets.all(5),
        //             child: Text(email_),
        //           ),
        //           Padding(
        //             padding: EdgeInsets.all(5),
        //             child: Text(gender_),
        //           ),
        //           Padding(
        //             padding: EdgeInsets.all(5),
        //             child: Text(aadhar_no_),
        //           ),
        //           Padding(
        //             padding: EdgeInsets.all(5),
        //             child: Text(qualification_),
        //           ),
        //
        //         ],
        //       ),
        //
        //     ],
        //   ),
        // ),
      ),
    );
  }


  String name_="";
  String place_="";
  String pin_="";
  String phone_="";
  String email_="";
  String gender_="";
  String aadhar_no_="";
  String qualification_="";
  String photo_="";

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
Widget _buildInfoRow(IconData icon, String info) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      children: [
        Icon(icon, color: Colors.blueGrey),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            info,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    ),
  );
}
