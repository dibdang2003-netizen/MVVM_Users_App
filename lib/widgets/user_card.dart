import 'package:flutter/material.dart';

import '../models/user_model.dart';

class UserCard extends StatelessWidget {

  final UserModel user;
  final VoidCallback onTap;

  const UserCard({
    super.key,
    required this.user,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.all(10),

      child: ListTile(

        onTap: onTap,

        leading: CircleAvatar(
          radius: 28,
          backgroundImage:
              NetworkImage("https://i.pravatar.cc/150?img=${user.id}"),
        ),

        title: Text(user.name),

        subtitle: Text(user.email),

        trailing: const Icon(Icons.arrow_forward_ios),

      ),
    );
  }
}