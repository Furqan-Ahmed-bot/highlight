import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class AthleteProfileRepository {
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

  Future<dynamic> uploadAcademicsInfo(dynamic data) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        AppUrl.uploadAcademicsInfo,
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

  Future<dynamic> uploadAttachment(File file) async {
    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        AppUrl.uploadAttachment,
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

  Future<dynamic> getProfile() async {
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

  Future<dynamic> getAllSportCategories() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.getAllSportCategories,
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

  Future<dynamic> editProfile(data) async {
    try {
      final response = await apiServices
          .getPatchApiResponse(AppUrl.myProfile, data, withHeader: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> editInfo(data) async {
    try {
      final response = await apiServices.getPatchApiResponse(
          AppUrl.uploadAcademicsInfo, data,
          withHeader: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
