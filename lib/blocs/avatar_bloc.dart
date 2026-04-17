import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'avatar_event.dart';
import 'avatar_state.dart';

class AvatarBloc extends Bloc<AvatarEvent, AvatarState> {
  final ImagePicker _picker = ImagePicker();

  AvatarBloc() : super(AvatarInitial()) {
    on<LoadAvatarEvent>(_onLoadAvatar);
    on<PickAvatarEvent>(_onPickAvatar);
    on<DeleteAvatarEvent>(_onDeleteAvatar);
  }

  Future<void> _onLoadAvatar(
      LoadAvatarEvent event, Emitter<AvatarState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    final savedPath = prefs.getString("avatarPath");
    emit(AvatarLoaded(savedPath));
  }

  Future<void> _onPickAvatar(
      PickAvatarEvent event, Emitter<AvatarState> emit) async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("avatarPath", picked.path);
      emit(AvatarLoaded(picked.path));
    }
  }

  Future<void> _onDeleteAvatar(
      DeleteAvatarEvent event, Emitter<AvatarState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("avatarPath");
    emit(const AvatarLoaded(null));
  }
}