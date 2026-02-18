//
// import 'dart:io';
// import 'package:forensic_evidences_using_blockchain/home.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart';
//
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
//
// void main() {
//   runApp(const CollectEvidence());
// }
//
// class CollectEvidence extends StatelessWidget {
//   const CollectEvidence({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Collect Evidence',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const CollectEvidencePage(title: 'Evidence'),
//     );
//   }
// }
//
// class CollectEvidencePage extends StatefulWidget {
//   const CollectEvidencePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<CollectEvidencePage> createState() => _CollectEvidencePageState();
// }
//
// class _CollectEvidencePageState extends State<CollectEvidencePage> {
//
//   File? uploadimage;
//   TextEditingController titleController= new TextEditingController();
//   TextEditingController descriptionController = new TextEditingController();
//   TextEditingController placeController = new TextEditingController();
//
//
//   final _formKey=GlobalKey<FormState>();
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     return WillPopScope(
//       onWillPop: () async{ return true; },
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Color.fromARGB(255, 18, 82, 98),
//           title: Text(widget.title),
//         ),
//         body: SingleChildScrollView(
//           child: Form(
//             key: _formKey,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 if (_selectedImage != null) ...{
//                   InkWell(
//                     child:
//                     Image.file(_selectedImage!, height: 400,),
//                     radius: 399,
//                     onTap: _checkPermissionAndChooseImage,
//                     // borderRadius: BorderRadius.all(Radius.circular(200)),
//                   ),
//                 } else ...{
//                   // Image(image: NetworkImage(),height: 100, width: 70,fit: BoxFit.cover,),
//                   InkWell(
//                     onTap: _checkPermissionAndChooseImage,
//                     child:Column(
//                       children: [
//                         Image(image: NetworkImage('https://cdn.pixabay.com/photo/2017/11/10/05/24/select-2935439_1280.png'),height: 200,width: 200,),
//                         Text('Select Image',style: TextStyle(color: Colors.cyan))
//                       ],
//                     ),
//                   ),
//                 },
//                 Padding(
//                   padding: const EdgeInsets.all(8),
//                   child: TextFormField(
//                     validator: (value) => Validatetitle(value!),
//                     controller: titleController,
//                     decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Title")),
//                   ),
//                 ),
//
//
//
//                 Padding(
//                   padding: const EdgeInsets.all(8),
//                   child: TextFormField(
//                     validator:(value)=>Validatedesc(value!),
//
//                     controller: descriptionController,
//                     decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Description")),
//                   ),
//                 ),
//
//                 Padding(
//                   padding: const EdgeInsets.all(8),
//                   child: TextFormField(
//                     validator:(value)=>Validateplace(value!),
//
//                     controller: placeController,
//
//                     decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Place")),
//                   ),
//                 ),
//
//
//                 ElevatedButton(
//                   onPressed: () {
//                     if(_formKey.currentState!.validate())
//                     {
//
//                       if(photo.isEmpty){
//                         Fluttertoast.showToast(msg: 'please upload an image');
//                       }else{
//                         _send_data() ;
//                       }
//                     }
//
//                   },
//                   child: Text("Upload"),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//   void _send_data() async{
//
//     String title = titleController.text;
//     String desc = descriptionController.text;
//     String place = placeController.text;
//
//
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     String caseid = sh.getString('eid').toString();
//
//     final urls = Uri.parse('$url/myapp/upload_evidence/');
//     try {
//
//       final response = await http.post(urls, body: {
//         'title': title,
//         'description': desc,
//         'place': place,
//         "image":photo,
//         "lid":lid,
//         "caseid":caseid,
//
//
//
//
//
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//
//           Fluttertoast.showToast(msg: 'Upload Successful');
//           Navigator.push(context, MaterialPageRoute(
//             builder: (context) => HomeDesign(title: 'Home',),));
//         }else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       }
//       else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     }
//     catch (e){
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//   File? _selectedImage;
//   String? _encodedImage;
//   Future<void> _chooseAndUploadImage() async {
//     final picker = ImagePicker();
//     final pickedImage = await picker.pickImage(source: ImageSource.gallery);
//
//     if (pickedImage != null) {
//       setState(() {
//         _selectedImage = File(pickedImage.path);
//         _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
//         photo = _encodedImage.toString();
//       });
//     }
//   }
//
//   Future<void> _checkPermissionAndChooseImage() async {
//     final PermissionStatus status = await Permission.mediaLibrary.request();
//     if (status.isGranted) {
//       _chooseAndUploadImage();
//     } else {
//       showDialog(
//         context: context,
//         builder: (BuildContext context) => AlertDialog(
//           title: const Text('Permission Denied'),
//           content: const Text(
//             'Please go to app settings and grant permission to choose an image.',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('OK'),
//             ),
//           ],
//         ),
//       );
//     }
//   }
//
//   String photo = '';
//
//   String? Validateplace(String value) {
//     if (value.isEmpty) {
//       return 'Please enter a place';
//     }
//
//     // Regular expression pattern to match place names
//     final pattern = r"^[a-zA-Z\s.,'-]+$";
//     final regExp = RegExp(pattern);
//
//     if (!regExp.hasMatch(value)) {
//       return 'Please enter a valid place name';
//     }
//
//     return null;
//   }
//
//
//
//   String? Validatetitle(String value){
//     if (value.isEmpty) {
//       return 'Please enter a name';
//     }
//
//     // Regular expression pattern to match place names
//     final pattern = r"^[a-zA-Z\s.,'-]+$";
//     final regExp = RegExp(pattern);
//
//     if (!regExp.hasMatch(value)) {
//       return 'Please enter a valid  name';
//     }
//
//     return null;
//
//   }
//
//   String? Validatedesc(String value){
//     if (value.isEmpty) {
//       return 'Please enter a name';
//     }
//
//     // Regular expression pattern to match place names
//     final pattern = r"^[a-zA-Z\s.,'-]+$";
//     final regExp = RegExp(pattern);
//
//     if (!regExp.hasMatch(value)) {
//       return 'Please enter a valid  name';
//     }
//
//     return null;
//
//   }
//
//
//
//
// }


import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:forensic_evidences_using_blockchain/home.dart';

void main() {
  runApp(const CollectEvidence());
}

class CollectEvidence extends StatelessWidget {
  const CollectEvidence({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Collect Evidence',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CollectEvidencePage(title: 'Evidence'),
    );
  }
}

class CollectEvidencePage extends StatefulWidget {
  const CollectEvidencePage({super.key, required this.title});

  final String title;

  @override
  State<CollectEvidencePage> createState() => _CollectEvidencePageState();
}

class _CollectEvidencePageState extends State<CollectEvidencePage> {
  File? _selectedFile;
  String? _encodedFile;
  String photo = '';
  String fileType = 'image'; // 'image' or 'video'

  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final placeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 18, 82, 98),
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => _checkPermissionAndChooseMedia(false),
                      child: const Text("Select Image"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => _checkPermissionAndChooseMedia(true),
                      child: const Text("Select Video"),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                if (_selectedFile != null)
                  fileType == 'image'
                      ? Image.file(_selectedFile!, height: 300)
                      : const Icon(Icons.videocam, size: 100, color: Colors.blue)
                else
                  Column(
                    children: [
                      Image.asset(
                        'assets/upload.jpg',
                        height: 200,
                        width: 200,
                      ),
                      const Text('No media selected', style: TextStyle(color: Colors.cyan)),
                    ],
                  ),

                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextFormField(
                    validator: (value) => validateTitle(value!),
                    controller: titleController,
                    decoration: const InputDecoration(
                        border: OutlineInputBorder(), label: Text("Title")),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextFormField(
                    validator: (value) => validateDescription(value!),
                    controller: descriptionController,
                    decoration: const InputDecoration(
                        border: OutlineInputBorder(), label: Text("Description")),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextFormField(
                    validator: (value) => validatePlace(value!),
                    controller: placeController,
                    decoration: const InputDecoration(
                        border: OutlineInputBorder(), label: Text("Place")),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (photo.isEmpty) {
                        Fluttertoast.showToast(msg: 'Please upload a file');
                      } else {
                        _sendData();
                      }
                    }
                  },
                  child: const Text("Upload"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _chooseAndUploadMedia(ImageSource source, bool isVideo) async {
    final picker = ImagePicker();
    final pickedFile = isVideo
        ? await picker.pickVideo(source: source)
        : await picker.pickImage(source: source);

    if (pickedFile != null) {
      final File file = File(pickedFile.path);
      final bytes = await file.readAsBytes();
      final encoded = base64Encode(bytes);

      setState(() {
        _selectedFile = file;
        _encodedFile = encoded;
        photo = _encodedFile.toString();
        fileType = isVideo ? 'video' : 'image';
      });
    }
  }

  Future<void> _checkPermissionAndChooseMedia(bool isVideo) async {
    final status = await Permission.mediaLibrary.request();
    if (status.isGranted) {
      _chooseAndUploadMedia(ImageSource.gallery, isVideo);
    } else {
      _showPermissionDeniedDialog();
    }
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Permission Denied'),
        content: const Text(
          'Please go to app settings and grant permission to choose media.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _sendData() async {
    String title = titleController.text;
    String desc = descriptionController.text;
    String place = placeController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? '';
    String lid = sh.getString('lid') ?? '';
    String caseid = sh.getString('eid') ?? '';

    final uri = Uri.parse('$url/myapp/upload_evidence/');

    try {
      final response = await http.post(uri, body: {
        'title': title,
        'description': desc,
        'place': place,
        'media': photo,
        'filetype': fileType,
        'lid': lid,
        'caseid': caseid,
      });

      if (response.statusCode == 200) {
        final status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Upload Successful');
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const HomeDesign(title: 'Home')));
        } else {
          Fluttertoast.showToast(msg: 'Upload Failed');
        }
      } else {
        Fluttertoast.showToast(msg: 'Server Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: $e');
    }
  }

  String? validateTitle(String value) {
    if (value.isEmpty) return 'Please enter a title';
    final pattern = r"^[a-zA-Z\s.,'-]+$";
    if (!RegExp(pattern).hasMatch(value)) {
      return 'Invalid title';
    }
    return null;
  }

  String? validateDescription(String value) {
    if (value.isEmpty) return 'Please enter a description';
    final pattern = r"^[a-zA-Z\s.,'-]+$";
    if (!RegExp(pattern).hasMatch(value)) {
      return 'Invalid description';
    }
    return null;
  }

  String? validatePlace(String value) {
    if (value.isEmpty) return 'Please enter a place';
    final pattern = r"^[a-zA-Z\s.,'-]+$";
    if (!RegExp(pattern).hasMatch(value)) {
      return 'Invalid place name';
    }
    return null;
  }
}
