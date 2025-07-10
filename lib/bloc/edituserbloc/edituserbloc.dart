import 'package:bloc/bloc.dart';
import 'package:expence_tracker_app/bloc/edituserbloc/edituserevent.dart';
import 'package:expence_tracker_app/bloc/edituserbloc/edituserstates.dart';

class EditUserBloc extends Bloc<EditUserEvent, EditUserStates> {
  EditUserBloc() : super(EditUserStates()) {
    on<EditTitle>(_addTitle);
    on<EditDescription>(_addDescription);
    on<EditProductPrice>(_addProductPrice);
    on<EditProductImage>(_addProductImage);
    on<EditDateTime>(_addDateTime);
    on<GetUserData>(_getUserData);
    on<EditUserData>(_editUser);
  }

  void _getUserData(GetUserData event, Emitter<EditUserStates> emit) {
    emit(state.copyWith(user: event.user));
  }

  void _addTitle(EditTitle event, Emitter<EditUserStates> emit) {
    emit(state.copyWith(title: event.title));
  }

  void _addDescription(EditDescription event, Emitter<EditUserStates> emit) {
    emit(state.copyWith(description: event.description));
  }

  void _addProductImage(EditProductImage event, Emitter<EditUserStates> emit) {
    emit(state.copyWith(image: event.image));
  }

  void _addProductPrice(EditProductPrice event, Emitter<EditUserStates> emit) {
    emit(state.copyWith(price: event.price));
  }

  void _addDateTime(EditDateTime event, Emitter<EditUserStates> emit) {
    emit(state.copyWith(dateTime: event.dateTime));
  }

  void _editUser(EditUserData event, Emitter<EditUserStates> emit) {

    final user = state.user;
    if (user == null) return;

    final updatedTitle = (state.title != null && state.title!.isNotEmpty)
        ? state.title!
        : user.title;

    final updatedDescription = (state.description != null && state.description!.isNotEmpty)
        ? state.description!
        : user.description;

    final updatedPrice = (state.price != null && state.price! > 0)
        ? state.price!
        : user.price;

    final updatedImage = (state.image != null && state.image!.isNotEmpty)
        ? state.image!
        : user.image;

    final updatedDateTime = state.dateTime ?? user.dateTime;

    user.title = updatedTitle;
    user.description = updatedDescription;
    user.price = updatedPrice;
    user.image = updatedImage;
    user.dateTime = updatedDateTime;

    user.save();

    emit(state.copyWith(user: user));
  }
}
