
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:forensic_evidences_using_blockchain/collect_and_verify.dart';
import 'package:forensic_evidences_using_blockchain/home.dart';
import 'package:forensic_evidences_using_blockchain/homenew.dart';
import 'package:forensic_evidences_using_blockchain/view%20evidence.dart';
import 'package:http/http.dart' as http;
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
      title: 'Flutter Demo',debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ViewCrime(title: 'Flutter Demo Home Page'),
    );
  }
}

class ViewCrime extends StatefulWidget {
  const ViewCrime({super.key, required this.title});


  final String title;

  @override
  State<ViewCrime> createState() => _ViewCrimeState();
}

class _ViewCrimeState extends State<ViewCrime> {

  _ViewCrimeState() {
    view_notification();
  }

  List<String> id_ = <String>[];
  List<String> crime_name_ = <String>[];
  List<String> place_ = <String>[];
  List<String> section_ = <String>[];
  List<String> date_ = <String>[];

  List<String> status_ = <String>[];

  List<String> policename_ = <String>[];
  List<String> policeemail_ = <String>[];
  List<String> policephone_ = <String>[];




  Future<void> view_notification() async {
    List<String> id = <String>[];
    List<String> crime_name = <String>[];
    List<String> place = <String>[];
    List<String> section = <String>[];
    List<String> date = <String>[];

    List<String> status = <String>[];

    List<String> policename = <String>[];
    List<String> policeemail = <String>[];
    List<String> policephone = <String>[];


    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/myapp/flut_viewcrime/';

      var data = await http.post(Uri.parse(url), body: {
        "lid":lid


      });
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        crime_name.add(arr[i]['crime_name'].toString());
        place.add(arr[i]['place'].toString());
        section.add(arr[i]['section'].toString());
        date.add(arr[i]['date']);

        status.add(arr[i]['status'].toString());

        policename.add(arr[i]['policename'].toString());
        policeemail.add(arr[i]['policeemail'].toString());
        policephone.add(arr[i]['policephone'].toString());

      }

      setState(() {
        id_ = id;
        crime_name_=crime_name;
        place_=place;
        section_=section;
        date_=date;

        status_=status;

        policename_=policename;
        policeemail_=policeemail;
        policephone_=policephone;


      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      //there is error during converting file image to base64 encoding.
    }
  }

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
      onWillPop: ()async{
        Navigator.push(context, MaterialPageRoute(
          builder: (context) => HomeDesign(title: "Home"),));
        return true;
      },
      child: Scaffold(
          appBar: AppBar(

            leading: BackButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeDesign(title: "")));
              }


            ),

            backgroundColor: Color.fromARGB(255, 18, 82, 98),

            title: Text(widget.title),
          ),

          body: ListView.builder(
            physics: BouncingScrollPhysics(),
            itemCount: id_.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          crime_name_[index],
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.redAccent,
                          ),
                        ),
                        SizedBox(height: 8),

                        _buildInfoRow(Icons.location_on, place_[index]),
                        _buildInfoRow(Icons.gavel, "Section: ${section_[index]}"),
                        _buildInfoRow(Icons.calendar_today, date_[index]),
                        _buildInfoRow(Icons.text_fields, status_[index]),

                        Divider(height: 20, thickness: 1),

                        Text(
                          "Registered Police Station",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),

                        _buildInfoRow(Icons.person, policename_[index]),
                        _buildInfoRow(Icons.email, policeemail_[index]),
                        _buildInfoRow(Icons.phone, policephone_[index]),

                        SizedBox(height: 12),

                        Row(
                          children: [
                        if (status_[index] == "Assigned")...{
                          ElevatedButton.icon(
                            onPressed: () async {
                              SharedPreferences sh = await SharedPreferences
                                  .getInstance();
                              sh.setString('eid', id_[index]);


                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CollectEvidencePage(
                                          title: 'Collect Evidence'),
                                ),
                              );


                              // Add evidence functionality
                            },
                            icon: Icon(Icons.add_photo_alternate),
                            label: Text("Add Evidence",
                              style: TextStyle(color: Colors.white),),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromARGB(255, 18, 82, 98),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        }
                        else...{
                          ElevatedButton.icon(
                            onPressed: () async {
                              Fluttertoast.showToast(msg: 'Action denied: Evidence cannot be added to a closed case');
                              view_notification();


                              // SharedPreferences sh = await SharedPreferences
                              //     .getInstance();
                              // sh.setString('eid', id_[index]);
                              //
                              //
                              // Navigator.pushReplacement(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) =>
                              //         CollectEvidencePage(
                              //             title: 'Collect Evidence'),
                              //   ),
                              // );
                              //
                              //
                              // // Add evidence functionality
                            },
                            icon: Icon(Icons.add_photo_alternate),
                            label: Text("Add Evidence",
                              style: TextStyle(color: Colors.white),),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromARGB(255, 18, 82, 98),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),

                        },

                            SizedBox(width: 2,),

                            ElevatedButton.icon(
                              onPressed: () async {

                                SharedPreferences sh = await SharedPreferences.getInstance();
                                sh.setString('eid', id_[index]);


                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ViewEvidencePage(title: 'View Evidence'),
                                  ),
                                );



                                // Add evidence functionality
                              },
                              icon: Icon(Icons.list),
                              label: Text("ViewEvidence",style: TextStyle(color: Colors.white),),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color.fromARGB(255, 18, 82, 98),
                                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),




                          ],
                        ),
SizedBox(height: 3,),
Row(children: [
  if (status_[index] == "Assigned")...{
    ElevatedButton.icon(
      onPressed: () async {
        SharedPreferences sh = await SharedPreferences.getInstance();
        String url = sh.getString('url') ?? '';
        String lid = sh.getString('lid') ?? '';

        final urls = Uri.parse('$url/myapp/staff_case_close/');
        try {
          final response = await http.post(urls, body: {
            'id': id_[index],
          });

          if (response.statusCode == 200) {
            String status = jsonDecode(response.body)['status'];
            if (status == 'ok') {
              Fluttertoast.showToast(msg: 'Case Closed');

              view_notification();
            } else {
              Fluttertoast.showToast(msg: 'Something went to wrong');
            }
          } else {
            Fluttertoast.showToast(msg: 'Network Error');
          }
        } catch (e) {
          Fluttertoast.showToast(msg: e.toString());
        }


        // Add evidence functionality
      },

      icon: Icon(Icons.verified),
      label: Text("Case Completed", style: TextStyle(color: Colors.white),),
      style: ElevatedButton.styleFrom(
        backgroundColor: Color.fromARGB(255, 18, 82, 98),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
  },

],)

                      ],
                    ),
                  ),
                ),
              );
            },
          )

        // body: ListView.builder(
          //   physics: BouncingScrollPhysics(),
          //   // padding: EdgeInsets.all(5.0),
          //   // shrinkWrap: true,
          //   itemCount: id_.length,
          //   itemBuilder: (BuildContext context, int index) {
          //     return ListTile(
          //       onLongPress: () {
          //         print("long press" + index.toString());
          //       },
          //       title: Padding(
          //           padding: const EdgeInsets.all(8.0),
          //           child: Column(
          //             children: [
          //               Card(
          //                 child:
          //                 Row(
          //                     children: [
          //                       // CircleAvatar(radius: 50,backgroundImage: NetworkImage(photo_[index])),
          //                       Column(
          //                         children: [
          //                           Padding(
          //                             padding: EdgeInsets.all(5),
          //                             child: Text(crime_name_[index]),
          //                           ),
          //                           Padding(
          //                             padding: EdgeInsets.all(5),
          //                             child: Text(place_[index]),
          //                           ),
          //                           Padding(
          //                             padding: EdgeInsets.all(5),
          //                             child: Text(section_[index]),
          //                           ),
          //                           Padding(
          //                             padding: EdgeInsets.all(5),
          //                             child: Text(date_[index]),
          //                           ),
          //                           Padding(
          //                             padding: EdgeInsets.all(5),
          //                             child: Text(policename_[index]),
          //                           ),
          //                           Padding(
          //                             padding: EdgeInsets.all(5),
          //                             child: Text(policeemail_[index]),
          //                           ),
          //                           Padding(
          //                             padding: EdgeInsets.all(5),
          //                             child: Text(policephone_[index]),
          //                           ),
          //
          //                           ElevatedButton(
          //                             onPressed: () {
          //                             },
          //                             child: Text("Add Evidence"),
          //                           ),
          //
          //
          //                         ],
          //                       ),
          //                     ]
          //                 )
          //
          //                 ,
          //                 elevation: 8,
          //                 margin: EdgeInsets.all(10),
          //               ),
          //             ],
          //           )),
          //     );
          //   },
          // )
        // This trailing comma makes auto-formatting nicer for build methods.
      ),
    );
  }
}
Widget _buildInfoRow(IconData icon, String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 15),
          ),
        ),
      ],
    ),
  );
}
