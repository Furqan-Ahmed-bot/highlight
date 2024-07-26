import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class BuisnessJobRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> createjob(dynamic data, File file, {is_draft}) async {
    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        is_draft == null
            ? AppUrl.businessJob
            : ('${AppUrl.businessJob}?is_draft=true'),
        data,
        files: [file],
        key: "banner",
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllJobs() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.geAllJobs,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllSports() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.geAllSports,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllAthletes() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.geAllAthletes,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getPopularAthletes() async {
    try {
      final response = await apiServices
          .getGetApiResponse(AppUrl.getPopularAthletes, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getNewAthletes() async {
    try {
      final response = await apiServices
          .getGetApiResponse(AppUrl.getNewAthletes, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
