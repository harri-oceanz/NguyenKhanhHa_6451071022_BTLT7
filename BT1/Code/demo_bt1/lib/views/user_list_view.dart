import 'package:demo_bt1/controller/user_controller.dart';
import 'package:demo_bt1/views/user_card.dart';
import 'package:demo_bt1/views/user_form.dart';
import 'package:flutter/material.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final UserController controller = UserController();

  @override
  void initState() {
    super.initState();
    controller.loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Get Users'), actions: [
        Text("6451071022", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ]),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              // UserForm(controller: controller),
              Expanded(
                child: UserCard(
                  users: controller.users,
                  controller: controller,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}