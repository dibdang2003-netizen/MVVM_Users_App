import 'package:flutter/material.dart';

import '../models/user_model.dart';

class DetailPage extends StatelessWidget {

  final UserModel user;

  const DetailPage({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(user.name),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            CircleAvatar(
              radius: 60,
              backgroundImage:
                  NetworkImage("https://i.pravatar.cc/300?img=${user.id}"),
            ),

            const SizedBox(height: 20),

            Text(
              user.name,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(Icons.email),
              title: Text(user.email),
            ),

            ListTile(
              leading: const Icon(Icons.phone),
              title: Text(user.phone),
            ),

            ListTile(
              leading: const Icon(Icons.language),
              title: Text(user.website),
            ),

          ],

        ),

      ),

    );
  }
}