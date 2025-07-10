


import 'package:image_picker/image_picker.dart';

class ImageUtiles{

  final _picked = ImagePicker();

  Future<XFile?>getcameraimage()async{
    final XFile?pickedimage = await _picked.pickImage(source: ImageSource.camera,imageQuality: 80);
    return pickedimage;
  }

  Future<XFile?>getgalleryimage()async{
    final XFile?pickdimage = await _picked.pickImage(source: ImageSource.gallery,imageQuality: 80);
    return pickdimage;
  }

}