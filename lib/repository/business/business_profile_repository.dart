import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class BuisnessProfileRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> uploadProfileInfo(dynamic data) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        AppUrl.myProfile,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }



  Future<dynamic> getAllUniversities() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.getAllUniversities,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
  
  Future<dynamic> uploadBusinessInfo(dynamic data) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        AppUrl.uploadBusinessInfo,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> uploadProfilePicture(File file) async {
    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        AppUrl.uploadProfilePicture,
        {},
        files: [file],
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> editBusinessProfile(dynamic data, isBusinessInfo) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        isBusinessInfo == true ? AppUrl.uploadBusinessInfo : AppUrl.myProfile,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getBussinessProfile() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.myProfile,
        withToken: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
