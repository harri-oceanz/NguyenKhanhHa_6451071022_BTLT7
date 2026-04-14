import 'package:demo_bt1/controller/user_controller.dart';
import 'package:demo_bt1/data/models/user.dart';
import 'package:flutter/material.dart';
class UserForm extends StatefulWidget {
  final UserController controller;

  const UserForm({super.key, required this.controller});

  @override
  State<UserForm> createState() => _UserFormState();
}

class _UserFormState extends State<UserForm> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  void submit() {
    UserModel user = UserModel(
      id: null,
      name: nameController.text,
      email: emailController.text,
    );

    widget.controller.createUser(user);

    nameController.clear();
    emailController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          TextField(
            controller: emailController,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: submit,
            child: const Text('Add User'),
          ),
        ],
      ),
    );
  }
}