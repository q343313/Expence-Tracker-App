


import 'package:bloc/bloc.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imageevent.dart';
import 'package:expence_tracker_app/bloc/imagepickerbloc/imagestates.dart';
import 'package:expence_tracker_app/utils/imageutiles.dart';

class ImageBloc extends Bloc<ImageEvent,ImageStates>{
  final ImageUtiles imageUtiles;
  ImageBloc(this.imageUtiles):super(ImageStates()){
    on<CameraCapture>(_cameracapture);
    on<GalleryCapture>(_gallerycapture);
    on<DeleteImage>(_deleteimage);
  }

  _cameracapture(CameraCapture event,Emitter<ImageStates>emit)async{
   final image = await imageUtiles.getcameraimage();
   emit(state.copyWith(image: image));
  }

  _gallerycapture(GalleryCapture event,Emitter<ImageStates>emit)async{
    final image = await imageUtiles.getgalleryimage();
    emit(state.copyWith(image: image));
  }

  _deleteimage(DeleteImage event,Emitter<ImageStates>emit){
    emit(state.copyWith(image: null));
  }

}