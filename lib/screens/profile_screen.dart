import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/avatar_bloc.dart';
import '../blocs/avatar_event.dart';
import '../blocs/avatar_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Профиль")),
      body: Center(
        child: BlocBuilder<AvatarBloc, AvatarState>(
          builder: (context, state) {
            String? avatarPath;
            if (state is AvatarLoaded) {
              avatarPath = state.avatarPath;
            }
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () =>
                      context.read<AvatarBloc>().add(PickAvatarEvent()),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: avatarPath != null
                        ? FileImage(File(avatarPath))
                        : const AssetImage("assets/default_avatar.png")
                    as ImageProvider,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () =>
                      context.read<AvatarBloc>().add(DeleteAvatarEvent()),
                  child: const Text("Удалить фото"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

