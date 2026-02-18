// import 'package:flutter/material.dart';
// import 'package:forensic_evidences_using_blockchain/constants.dart';
// import 'package:forensic_evidences_using_blockchain/home.dart';
// import 'package:forensic_evidences_using_blockchain/view_crime.dart';
//
// import 'package:google_fonts/google_fonts.dart';
//
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// void main() {
//   runApp(const ViewEvidence());
// }
//
// class ViewEvidence extends StatelessWidget {
//   const ViewEvidence({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Evidence',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewEvidencePage(title: 'View Evidence'),
//     );
//   }
// }
//
// class ViewEvidencePage extends StatefulWidget {
//   const ViewEvidencePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewEvidencePage> createState() => _ViewEvidencePageState();
// }
//
// class _ViewEvidencePageState extends State<ViewEvidencePage> {
//
//   _ViewEvidencePageState(){
//     ViewEvidence();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> date_= <String>[];
//   List<String> time_= <String>[];
//   List<String> title_= <String>[];
//   List<String> description_= <String>[];
//   List<String> place_= <String>[];
//   List<String> photo_= <String>[];
//
//   Future<void> ViewEvidence() async {
//     List<String> id = <String>[];
//     List<String> date = <String>[];
//     List<String> time = <String>[];
//     List<String> title = <String>[];
//     List<String> description = <String>[];
//     List<String> place = <String>[];
//     List<String> photo = <String>[];
//
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String cid = sh.getString('eid').toString();
//       String img_url = sh.getString('img_url').toString();
//       String url = '$urls/myapp/staff_view_evidence/';
//
//       var data = await http.post(Uri.parse(url), body: {
//
//         'lid':lid,
//         'cid':cid,
//
//       });
//       var jsondata = json.decode(data.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr.length);
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         date.add(arr[i]['date_entrya'].toString());
//         time.add(arr[i]['timea'].toString());
//         title.add(arr[i]['titlea'].toString());
//         description.add(arr[i]['descriptiona'].toString());
//         place.add(arr[i]['placea'].toString());
//         photo.add(img_url+arr[i]['filenamea'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         date_ = date;
//         time_ = time;
//         title_ = title;
//         description_ = description;
//         place_ = place;
//         photo_ = photo;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//       //there is error during converting file image to base64 encoding.
//     }
//   }
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//
//
//
//     return WillPopScope(
//       onWillPop: () async{
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => HomeDesign(title: 'Home')),
//         );
//
//
//
//         return false; },
//       child: Scaffold(
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           backgroundColor: Colors.white,
//           elevation: 0.0,
//           leadingWidth: 0.0,
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CircleAvatar(
//                 backgroundColor: Colors.grey.shade300,
//                 radius: 20.0,
//                 child: IconButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ViewCrime(title: 'View Crime')),
//                     );
//                   },
//                   splashRadius: 1.0,
//                   icon: Icon(
//                     Icons.arrow_back_ios_new,
//                     color: kDarkGreenColor,
//                     size: 24.0,
//                   ),
//                 ),
//               ),
//               Text(
//                 'View Evidence',
//                 style: GoogleFonts.poppins(
//                   color: kDarkGreenColor,
//                   fontSize: 22.0,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               SizedBox(
//                 width: 40.0,
//                 child: IconButton(
//                   onPressed: () {},
//                   splashRadius: 1.0,
//                   icon: Icon(
//                     Icons.more_vert,
//                     color: Colors.white,
//                     size: 34.0,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//
//         body: ListView.builder(
//           physics: BouncingScrollPhysics(),
//           // padding: EdgeInsets.all(5.0),
//           // shrinkWrap: true,
//           itemCount: id_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return ListTile(
//               onLongPress: () {
//                 print("long press" + index.toString());
//               },
//               title: Padding(
//                   padding: const EdgeInsets.all(0),
//                   child: Column(
//                     children: [
//                       Container(
//                         width: 400,
//                         child: Card(
//                           elevation: 6,
//                           margin: EdgeInsets.all(10),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Container(
//                             color: kGinColor,
//                             padding: EdgeInsets.all(16),
//                             child: Column(
//
//                               crossAxisAlignment: CrossAxisAlignment.start,
//
//                               children:[
//                                 // CircleAvatar(radius: 80,backgroundImage: NetworkImage(photo_[index]),),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.center, // Align the content centrally
//                                   children: [
//                                     IconButton(
//                                       icon: Icon(Icons.play_arrow),
//                                       onPressed: () => _launchURL(photo_[index]),
//                                     ),
//                                     Text(
//                                       'View File', // The text label
//                                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold), // Customize the style
//                                     ),
//                                   ],
//                                 ),
//                                 Text(
//                                   "Date: " + date_[index],
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 SizedBox(height: 8),
//                                 Text(
//                                   "Time: " + time_[index],
//                                   style: TextStyle(fontSize: 16),
//                                 ),
//                                 SizedBox(height: 8),
//                                 Text(
//                                   "Title: " + title_[index],
//                                   style: TextStyle(fontSize: 16),
//                                 ),
//                                 SizedBox(height: 8),
//                                 Text(
//                                   "Place: " + place_[index],
//                                   style: TextStyle(fontSize: 16),
//                                 ),
//                                 SizedBox(height: 8),
//                                 // Text(
//                                 //   "Photo: " + photo_[index],
//                                 //   style: TextStyle(fontSize: 16),
//                                 // ),
//                                 SizedBox(height: 8),
//                                 Text(
//                                   "Description: " + description_[index],
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     // color: description_[index] == "Replied"
//                                     //     ? Colors.green
//                                     //     : Colors.red,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//
//
//
//
//                     ],
//                   )),
//             );
//           },
//         ),
//
//
//       ),
//     );
//   }
//
//   Future<void> _launchURL(String url) async {
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       throw 'Could not launch $url';
//     }
//   }
// }

//======================
// import 'package:flutter/material.dart';
// import 'package:forensic_evidences_using_blockchain/constants.dart';
// import 'package:forensic_evidences_using_blockchain/home.dart';
// import 'package:forensic_evidences_using_blockchain/view_crime.dart';
//
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// void main() {
//   runApp(ViewEvidence());
// }
//
// class ViewEvidence extends StatelessWidget {
//   const ViewEvidence({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Evidence',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: ViewEvidencePage(title: 'View Evidence'),
//     );
//   }
// }
//
// class ViewEvidencePage extends StatefulWidget {
//   final String title;
//   const ViewEvidencePage({super.key, required this.title});
//
//   @override
//   State<ViewEvidencePage> createState() => _ViewEvidencePageState();
// }
//
// class _ViewEvidencePageState extends State<ViewEvidencePage> {
//   List<String> id_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> time_ = <String>[];
//   List<String> title_ = <String>[];
//   List<String> description_ = <String>[];
//   List<String> place_ = <String>[];
//   List<String> photo_ = <String>[];
//
//   @override
//   void initState() {
//     super.initState();
//     ViewEvidence();
//   }
//
//   Future<void> ViewEvidence() async {
//     List<String> id = <String>[];
//     List<String> date = <String>[];
//     List<String> time = <String>[];
//     List<String> title = <String>[];
//     List<String> description = <String>[];
//     List<String> place = <String>[];
//     List<String> photo = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String cid = sh.getString('eid').toString();
//       String img_url = sh.getString('img_url').toString();
//       String url = '$urls/myapp/staff_view_evidence/';
//
//       var data = await http.post(Uri.parse(url), body: {
//         'lid': lid,
//         'cid': cid,
//       });
//
//       var jsondata = json.decode(data.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//       print(arr.length);
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['lida'].toString());
//         date.add(arr[i]['date_entrya'].toString());
//         time.add(arr[i]['timea'].toString());
//         title.add(arr[i]['titlea'].toString());
//         description.add(arr[i]['descriptiona'].toString());
//         place.add(arr[i]['placea'].toString());
//         photo.add(img_url + arr[i]['filenamea'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         date_ = date;
//         time_ = time;
//         title_ = title;
//         description_ = description;
//         place_ = place;
//         photo_ = photo;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => ViewCrime(title: 'Home')),
//         );
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           backgroundColor: Colors.white,
//           elevation: 0.0,
//           leadingWidth: 0.0,
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CircleAvatar(
//                 backgroundColor: Colors.grey.shade300,
//                 radius: 20.0,
//                 child: IconButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ViewCrime(title: 'View Crime')),
//                     );
//                   },
//                   splashRadius: 1.0,
//                   icon: Icon(
//                     Icons.arrow_back_ios_new,
//                     color: kDarkGreenColor,
//                     size: 24.0,
//                   ),
//                 ),
//               ),
//               Text(
//                 'View Evidence',
//                 style: GoogleFonts.poppins(
//                   color: kDarkGreenColor,
//                   fontSize: 22.0,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               SizedBox(
//                 width: 40.0,
//                 child: IconButton(
//                   onPressed: () {},
//                   splashRadius: 1.0,
//                   icon: Icon(
//                     Icons.more_vert,
//                     color: Colors.white,
//                     size: 34.0,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         body: ListView.builder(
//           physics: BouncingScrollPhysics(),
//           itemCount: id_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return ListTile(
//               onLongPress: () {
//                 print("long press" + index.toString());
//               },
//               title: Padding(
//                 padding: const EdgeInsets.all(0),
//                 child: Column(
//                   children: [
//                     Container(
//                       width: 400,
//                       child: Card(
//                         elevation: 6,
//                         margin: EdgeInsets.all(10),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Container(
//                           color: kGinColor,
//                           padding: EdgeInsets.all(16),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   photo_[index].contains(".jpg")?Image(image: NetworkImage(photo_[index]),height: 200,width: 200,):IconButton(
//                                     icon: Icon(Icons.play_arrow),
//                                     onPressed: () => _launchURL(photo_[index]),
//                                   ),
//                                   photo_[index].contains(".jpg")?Text(""):Text(
//                                     'View File',
//                                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                                   ),
//                                 ],
//                               ),
//                               Text(
//                                 "Date: " + date_[index],
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               SizedBox(height: 8),
//                               Text("Time: " + time_[index], style: TextStyle(fontSize: 16)),
//                               SizedBox(height: 8),
//                               Text("Title: " + title_[index], style: TextStyle(fontSize: 16)),
//                               SizedBox(height: 8),
//                               Text("Place: " + place_[index], style: TextStyle(fontSize: 16)),
//                               SizedBox(height: 8),
//                               Text("Description: " + description_[index], style: TextStyle(fontSize: 16)),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Future<void> _launchURL(String url) async {
//     final encodedUrl = Uri.encodeFull(url);
//     if (await canLaunch(encodedUrl)) {
//       await launch(encodedUrl);
//     } else {
//       print("Could not launch $encodedUrl");
//       // Optionally show a snackbar or alert
//     }
//   }
//
// }

import 'package:flutter/material.dart';
import 'package:forensic_evidences_using_blockchain/constants.dart';
import 'package:forensic_evidences_using_blockchain/home.dart';
import 'package:forensic_evidences_using_blockchain/view_crime.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(ViewEvidence());
}

class ViewEvidence extends StatelessWidget {
  const ViewEvidence({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Evidence',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: ViewEvidencePage(title: 'View Evidence'),
    );
  }
}

class ViewEvidencePage extends StatefulWidget {
  final String title;
  const ViewEvidencePage({super.key, required this.title});

  @override
  State<ViewEvidencePage> createState() => _ViewEvidencePageState();
}

class _ViewEvidencePageState extends State<ViewEvidencePage> {
  List<String> id_ = <String>[];
  List<String> date_ = <String>[];
  List<String> time_ = <String>[];
  List<String> title_ = <String>[];
  List<String> description_ = <String>[];
  List<String> place_ = <String>[];
  List<String> photo_ = <String>[];

  @override
  void initState() {
    super.initState();
    ViewEvidence();
  }

  Future<void> ViewEvidence() async {
    List<String> id = <String>[];
    List<String> date = <String>[];
    List<String> time = <String>[];
    List<String> title = <String>[];
    List<String> description = <String>[];
    List<String> place = <String>[];
    List<String> photo = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String cid = sh.getString('eid').toString();
      String img_url = sh.getString('img_url').toString();
      String url = '$urls/myapp/staff_view_evidence/';

      var data = await http.post(Uri.parse(url), body: {
        'lid': lid,
        'cid': cid,
      });

      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];
      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['lida'].toString());
        date.add(arr[i]['date_entrya'].toString());
        time.add(arr[i]['timea'].toString());
        title.add(arr[i]['titlea'].toString());
        description.add(arr[i]['descriptiona'].toString());
        place.add(arr[i]['placea'].toString());
        photo.add(img_url + arr[i]['filenamea'].toString());
      }

      setState(() {
        id_ = id;
        date_ = date;
        time_ = time;
        title_ = title;
        description_ = description;
        place_ = place;
        photo_ = photo;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  bool isImage(String url) {
    final lowerUrl = url.toLowerCase();
    return lowerUrl.endsWith('.jpg') ||
        lowerUrl.endsWith('.jpeg') ||
        lowerUrl.endsWith('.png') ||
        lowerUrl.endsWith('.webp');
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ViewCrime(title: 'Home')),
        );
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0.0,
          leadingWidth: 0.0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey.shade300,
                radius: 20.0,
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ViewCrime(title: 'View Crime')),
                    );
                  },
                  splashRadius: 1.0,
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: kDarkGreenColor,
                    size: 24.0,
                  ),
                ),
              ),
              Text(
                'View Evidence',
                style: GoogleFonts.poppins(
                  color: kDarkGreenColor,
                  fontSize: 22.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(
                width: 40.0,
                child: IconButton(
                  onPressed: () {},
                  splashRadius: 1.0,
                  icon: Icon(
                    Icons.more_vert,
                    color: Colors.white,
                    size: 34.0,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              onLongPress: () {
                print("long press" + index.toString());
              },
              title: Padding(
                padding: const EdgeInsets.all(0),
                child: Column(
                  children: [
                    Container(
                      width: 400,
                      child: Card(
                        elevation: 6,
                        margin: EdgeInsets.all(10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          color: kGinColor,
                          padding: EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  isImage(photo_[index])
                                      ? Image.network(photo_[index], height: 200, width: 200)
                                      : Column(
                                    children: [
                                      IconButton(
                                        icon: Icon(Icons.play_arrow),
                                        onPressed: () => _launchURL(photo_[index]),
                                      ),
                                      Text(
                                        'View File',
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Text(
                                "Date: " + date_[index],
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text("Time: " + time_[index], style: TextStyle(fontSize: 16)),
                              SizedBox(height: 8),
                              Text("Title: " + title_[index], style: TextStyle(fontSize: 16)),
                              SizedBox(height: 8),
                              Text("Place: " + place_[index], style: TextStyle(fontSize: 16)),
                              SizedBox(height: 8),
                              Text("Description: " + description_[index], style: TextStyle(fontSize: 16)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final encodedUrl = Uri.encodeFull(url);
    if (await canLaunch(encodedUrl)) {
      await launch(encodedUrl);
    } else {
      print("Could not launch $encodedUrl");
    }
  }
}
