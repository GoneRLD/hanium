import 'package:alumni_developer/presentation/home/notification/notification_list.dart';
import 'package:flutter/material.dart';

class NotificationMainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text('알림 및 채팅'),
          ),
          body: Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: TabBar(
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.black,
                      labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                      indicator: BoxDecoration(
                          color: Colors.deepPurple,
                          borderRadius: BorderRadius.circular(25.0)),
                      tabs: [Tab(text: '알림'), Tab(text: '채팅')]),
                ),
                Expanded(
                    child: TabBarView(children: [
                      NotificationList(),
                      Center( child: Text('메세지'))
                  //여기에 메세지랑 알림 리스트 페이지 작성
                ]))
              ],
            ),
          ),
        ));
  }
}
