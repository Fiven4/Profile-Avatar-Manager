import 'package:equatable/equatable.dart';

abstract class AvatarState extends Equatable {
  const AvatarState();

  @override
  List<Object?> get props => [];
}

class AvatarInitial extends AvatarState {}

class AvatarLoaded extends AvatarState {
  final String? avatarPath;

  const AvatarLoaded(this.avatarPath);

  @override
  List<Object?> get props => [avatarPath];
}