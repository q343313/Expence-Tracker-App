


import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

class ImageStates extends Equatable{

  final XFile?image;

  ImageStates({
    this.image
});

  ImageStates copyWith({XFile?image}){
    return ImageStates(
    image: image
    );
}

  @override
  List<Object?> get props => [image];

}