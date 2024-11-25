// ignore_for_file: unnecessary_brace_in_string_interps, unused_local_variable, avoid_print

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class SettingRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> getPrivacyPolicy() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.privacyPolicy, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> deleteAccount() async {
    try {
      final response = await apiServices.getDeleteApiResponse(AppUrl.deleteAccount, withHeader: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
