import 'package:alumni_developer/presentation/home/notification/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../colors.dart';

class NotificationList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(NotificationController());
    return Expanded(
      child: Obx(
        () => ListView.builder(
            itemCount: NotificationController.to.notificationHistory.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(4.0),
                      child: Column(
                        children: [
                          CircleAvatar(
                            foregroundColor: Colors.white,
                            backgroundColor: mainColor,
                            child: Icon(Icons.person),
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Text(
                              NotificationController
                                  .to.notificationHistory[index],
                              textAlign: TextAlign.start,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
      ),
    );
  }
}
