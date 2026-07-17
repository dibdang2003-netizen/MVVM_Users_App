import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/user_viewmodel.dart';
import '../widgets/user_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<UserViewModel>(context, listen: false).loadUsers();
    });
  }

  @override
  Widget build(BuildContext context) {

    final vm = Provider.of<UserViewModel>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text("Liste des utilisateurs"),
        centerTitle: true,
      ),

      body: vm.isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(

              onRefresh: () async {
                await vm.loadUsers();
              },

              child: ListView.builder(

                itemCount: vm.users.length,

                itemBuilder: (context, index) {

                  final user = vm.users[index];

                  return UserCard(

                    user: user,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) => DetailPage(user: user),

                        ),

                      );

                    },

                  );

                },

              ),

            ),
    );
  }
}