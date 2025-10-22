import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskoflagran/presentation/bloc/user_bloc.dart';
import 'package:taskoflagran/presentation/bloc/user_event.dart';
import 'package:taskoflagran/presentation/bloc/user_state.dart';
import 'package:taskoflagran/presentation/pages/edit_user_page.dart';

class UserListPage extends StatelessWidget {
  const UserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User List")),
      body: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          if (state is UserLoaded) {
            return ListView.builder(
              itemCount: state.users.length,
              itemBuilder: (context, index) {
                final user = state.users[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(user.name),
                    subtitle: Text('${user.email}\n${user.city}'),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        final updatedUser = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditUserPage(user: user),
                          ),
                        );

                        if (updatedUser != null && context.mounted) {
                          context.read<UserBloc>().add(EditUser(updatedUser));
                        }
                      },
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
