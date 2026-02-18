import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:forensic_evidences_using_blockchain/design/ui/login.dart';
import 'package:forensic_evidences_using_blockchain/home.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'login.dart';
void main() {
  runApp(const MyChangePassword());
}

class MyChangePassword extends StatelessWidget {
  const MyChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ChangePassword',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ChangePassword(title: 'ChangePassword'),
    );
  }
}

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key, required this.title});

  final String title;

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {

  TextEditingController current_passwordController= new TextEditingController();
  TextEditingController new_passwordController= new TextEditingController();
  TextEditingController confirm_passwordController= new TextEditingController();


  @override
  Widget build(BuildContext context) {



    return WillPopScope(
      onWillPop: () async{

        Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeDesign(title: '',)));
        return true; },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton( ),

          backgroundColor: Color.fromARGB(255, 18, 82, 98),
          title: Text(widget.title),
        ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(height: 40),

                Center(
                  child: Text(
                    "Change Password",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),

                SizedBox(height: 30),

                _buildPasswordField(
                  controller: current_passwordController,
                  label: "Current Password",
                  icon: Icons.lock_outline,
                  obscureText: true,
                ),

                _buildPasswordField(
                  controller: new_passwordController,
                  label: "New Password",
                  icon: Icons.lock,
                  obscureText: true,
                ),

                _buildPasswordField(
                  controller: confirm_passwordController,
                  label: "Confirm Password",
                  icon: Icons.lock_reset,
                  obscureText: true,
                ),

                SizedBox(height: 30),

                ElevatedButton.icon(
                  icon: Icon(Icons.refresh),
                  onPressed: () async {
                    String current_password = current_passwordController.text;
                    String new_password = new_passwordController.text;
                    String confirm_password = confirm_passwordController.text;

                    SharedPreferences sh = await SharedPreferences.getInstance();
                    String url = sh.getString('url') ?? '';
                    String lid = sh.getString('lid') ?? '';

                    final urls = Uri.parse('$url/myapp/change_password/');
                    try {
                      final response = await http.post(urls, body: {
                        'current_password': current_password,
                        'new_password': new_password,
                        'confirm_password': confirm_password,
                        'lid': lid,
                      });

                      if (response.statusCode == 200) {
                        String status = jsonDecode(response.body)['status'];
                        if (status == 'ok') {
                          Fluttertoast.showToast(msg: 'Password Changed Successfully');
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Login(),
                            ),
                          );
                        } else {
                          Fluttertoast.showToast(msg: 'Incorrect Password');
                        }
                      } else {
                        Fluttertoast.showToast(msg: 'Network Error');
                      }
                    } catch (e) {
                      Fluttertoast.showToast(msg: e.toString());
                    }
                  },
                  label: Text("Reset Password"),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    textStyle: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          )

        // body: SingleChildScrollView(
        //   child: Column(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     children: <Widget>[
        //
        //       Padding(
        //         padding: const EdgeInsets.all(8),
        //         child: TextField(
        //           controller: current_passwordController,
        //
        //           decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Current Password")),
        //         ),
        //       ),
        //       Padding(
        //         padding: const EdgeInsets.all(8),
        //         child: TextField(
        //           controller: new_passwordController,
        //
        //           decoration: InputDecoration(border: OutlineInputBorder(),label: Text("New Password")),
        //         ),
        //       ),      Padding(
        //         padding: const EdgeInsets.all(8),
        //         child: TextField(
        //           controller: confirm_passwordController,
        //
        //           decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Confirm Password")),
        //         ),
        //       ),
        //
        //       ElevatedButton(
        //         onPressed: () async {
        //
        //           String current_password= current_passwordController.text.toString();
        //           String new_password= new_passwordController.text.toString();
        //           String confirm_password= confirm_passwordController.text.toString();
        //
        //
        //
        //           SharedPreferences sh = await SharedPreferences.getInstance();
        //           String url = sh.getString('url').toString();
        //           String lid = sh.getString('lid').toString();
        //
        //           final urls = Uri.parse('$url/myapp/change_password/');
        //           try {
        //             final response = await http.post(urls, body: {
        //               'current_password':current_password,
        //               'new_password':new_password,
        //               'confirm_password':confirm_password,
        //               'lid':lid,
        //
        //
        //
        //
        //             });
        //             if (response.statusCode == 200) {
        //               String status = jsonDecode(response.body)['status'];
        //               if (status=='ok') {
        //                 Fluttertoast.showToast(msg: 'Password Changed Successfully');
        //                 Navigator.push(
        //                     context,
        //                     MaterialPageRoute(builder: (context) => MyLoginPage(title: 'Login',)));
        //               }else {
        //                 Fluttertoast.showToast(msg: 'Incorrect Password');
        //               }
        //             }
        //             else {
        //               Fluttertoast.showToast(msg: 'Network Error');
        //             }
        //           }
        //           catch (e){
        //             Fluttertoast.showToast(msg: e.toString());
        //           }
        //
        //         },
        //         child: Text("Reset"),
        //       ),
        //     ],
        //   ),
        // ),
      ),
    );
  }
}
Widget _buildPasswordField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  bool obscureText = true,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: label,
        prefixIcon: Icon(icon),
      ),
    ),
  );
}
