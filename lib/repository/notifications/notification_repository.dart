// ignore_for_file: unnecessary_brace_in_string_interps, unused_local_variable, avoid_print

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class NotificationRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> getAllNotification() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.allNotifications,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  
}
 