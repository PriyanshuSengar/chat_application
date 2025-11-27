import 'package:chat_application/Services/auth/auth_service.dart';
import 'package:chat_application/Services/auth/chat/chat_service.dart';
import 'package:chat_application/components/my_drawer.dart';
import 'package:chat_application/components/user_tile.dart';
import 'package:chat_application/pages/chat_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      drawer: MyDrawer(),
      body: _buildUserList(),
    );
  }

  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatService.getUserStream(),
      builder: (context, snapshot) {
        // error
        if (snapshot.hasError) {
          return Text("Error");
        }
        // loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text("Loading");
        }
        // return list view
        return ListView(
          children:
              snapshot.data!
                  .map<Widget>(
                    (UserData) => _buildUserListItem(UserData, context),
                  )
                  .toList(),
        );
      },
    );
  }

  // build individual list tile user
  Widget _buildUserListItem(
    Map<String, dynamic> UserData,
    BuildContext context,
  ) {
    if (UserData['email'] != _authService.getcurrentUser()!.email) {
      return UserTile(
        text: UserData["email"],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => ChatPage(
                    recieverEmail: UserData["email"],
                    reciverID: UserData["uid"],
                  ),
            ),
          );
        },
      );
    } else {
      return Container();
    }
  }
}
