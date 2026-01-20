import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_app/providers/user_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class Settings extends ConsumerStatefulWidget {
  const Settings({super.key});

  @override
  ConsumerState<Settings> createState() => _SettingsState();
}

class _SettingsState extends ConsumerState<Settings> {
  TextEditingController _nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    LocalUser currentUser = ref.watch(userProvider);
    _nameController.text = currentUser.user.name;
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: () async {
                final ImagePicker _picker = ImagePicker();
                final XFile? pickedImage = await _picker.pickImage(
                  source: ImageSource.gallery,
                  requestFullMetadata: false,
                );
                if (pickedImage != null) {
                  ref
                      .read(userProvider.notifier)
                      .updateImage(File(pickedImage.path));
                }
              },
              child: CircleAvatar(
                radius: 100,
                foregroundImage: NetworkImage(currentUser.user.profilePic),
              ),
            ),
            SizedBox(height: 10),
            Center(child: Text("Click on the Image to change it")),
            TextFormField(
              decoration: InputDecoration(labelText: "Enter your name"),
              controller: _nameController,
            ),
            TextButton(
              onPressed: () {
                ref
                    .read(userProvider.notifier)
                    .updateName(_nameController.text);
              },
              child: Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
