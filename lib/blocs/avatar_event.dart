import 'package:equatable/equatable.dart';

abstract class AvatarEvent extends Equatable {
  const AvatarEvent();

  @override
  List<Object?> get props => [];
}

class LoadAvatarEvent extends AvatarEvent {}

class PickAvatarEvent extends AvatarEvent {}

class DeleteAvatarEvent extends AvatarEvent {}