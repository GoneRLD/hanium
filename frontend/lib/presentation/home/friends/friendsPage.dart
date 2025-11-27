import 'package:flutter/material.dart';

class FriendsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('친구 찾기'),
      ),
      body: Center(
        child: Text("Let's find your friends!"),
      ),
    );
  }
}