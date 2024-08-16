// ignore_for_file: unnecessary_brace_in_string_interps, unused_local_variable, avoid_print

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class AllAthleteRepository {
  BaseApiServices apiServices = NetworkApiService();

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

  Future<dynamic> getRegionalAthletes() async {
    try {
      final response = await apiServices
          .getGetApiResponse(AppUrl.getRegionalAthletes, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getSingleAthletes(id) async {
    try {
      final response = await apiServices.getGetApiResponse(
          '${AppConfig.baseUrl}athletes/${id}',
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getFilteredAthletes(Map<String, dynamic> params) async {
    String url = '${AppConfig.baseUrl}athletes?';
    List<String> queryParams = [];

    if (params['type'] != null) {
      queryParams.add('type=${params['type']}');
    }
    if (params['rating'] != null) {
      queryParams.add('rating=${params['rating']}');
    }
    if (params['sportIds'].isNotEmpty) {
      queryParams.add('sportIds=${params['sportIds']}');
    }
    if (params['instagramFollowersGreaterThan'] != null) {
      queryParams.add(
          'instagramFollowersGreaterThan=${params['instagramFollowersGreaterThan']}');
    }
    if (params['distance'] != null) {
      queryParams.add('distance=${params['distance']}');
    }

    url += queryParams.join('&');

    print('Url: $url');

    try {
      final response =
          await apiServices.getGetApiResponse(url, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
