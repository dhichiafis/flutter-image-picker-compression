import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;


//we have to ensure that image picker and flutter_image_compress dependencies are installed

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
 // TextEditingController myimage=TextEditingController();
  //the function is to 
  Future<File?> compressImage(File file)async{
    final dir = await getTemporaryDirectory();

  final targetPath = p.join(
    dir.path,
    "${DateTime.now().millisecondsSinceEpoch}.jpg",
  );
  final result = await FlutterImageCompress.compressAndGetFile(
    file.absolute.path,
    targetPath,
    quality: 70, // 0-100 (recommended 60–75)
    minWidth: 800,
    minHeight: 800,
  );

  if (result == null) return null;

  return File(result.path);
  }
  XFile? productImage;
  final ImagePicker picker = ImagePicker();
  //the function is expected to load an image and save it in our controller
  //now that we are loading the image from the device we have to convert it into the file 
  Future<void> loadImage()async{
    final XFile? imageLoaded=await picker.pickImage(source: ImageSource.gallery);
    if(imageLoaded!=null){
      File originalFile=File(imageLoaded.path);
      File? compressedFile=await compressImage(originalFile);
      if(compressedFile!=null){
        setState(() {
        productImage=XFile(compressedFile.path);
        print(productImage);
      });
      }
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 20,left: 12,right: 12,bottom: 40),
        child: Column(
          children: [
            Center(
              child: Text('This is the image compressor and upload'),),
            Stack(
              children: [
                Container(
                  width: 150,
                  height: 150,
                  child: productImage==null?Center(child: Icon(Icons.image),):ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(20),
                    child: Image.file(File(productImage!.path),fit: BoxFit.cover,width: 150,height: 150,),//converting the image path so that it can be rendered
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                    color: Colors.black38,width: 1),
                    borderRadius: BorderRadius.circular(20)
                  ),
              ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: IconButton(
                    onPressed: (){
                    loadImage();
                  }, icon: Icon(Icons.camera,size: 40,color: Colors.black12,)))
              ],
            )
          ],
        ),
        ),
    );
  }
}