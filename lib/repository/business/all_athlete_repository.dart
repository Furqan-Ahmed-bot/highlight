// ignore_for_file: unnecessary_brace_in_string_interps, unused_local_variable, avoid_print

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class AllAthleteRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> getAllAthletes({isAllVisible}) async {
    try {
      final response = await apiServices.getGetApiResponse(isAllVisible == true ? AppUrl.AllAthletes : AppUrl.geAllAthletes, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getPopularAthletes({isAllVisible}) async {
    try {
      final response =
          await apiServices.getGetApiResponse(isAllVisible == true ? AppUrl.AllPopularAthletes : AppUrl.getPopularAthletes, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getNewAthletes({isAllVisible}) async {
    try {
      final response = await apiServices.getGetApiResponse(isAllVisible == true ? AppUrl.AllNewAthletes : AppUrl.getNewAthletes, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getUniversityAthletes({isAllVisible}) async {
    try {
      final response =
          await apiServices.getGetApiResponse(isAllVisible == true ? AppUrl.AllUniversityAthletes : AppUrl.getUniversityAthletes, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> reportJob(data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.reportJob,
        data,
        withHeader: true,
      );

      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getRegionalAthletes({isAllVisible}) async {
    try {
      final response = await apiServices.getGetApiResponse(isAllVisible ? AppUrl.AllRegionalAthletes : AppUrl.getRegionalAthletes, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getSingleAthletes(id) async {
    try {
      final response = await apiServices.getGetApiResponse('${AppConfig.baseUrl}athletes/${id}', withToken: true);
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
    if (params['universityIds'].isNotEmpty) {
      queryParams.add('universityIds=${params['universityIds']}');
    }
    if (params['instagramFollowersGreaterThan'] != null) {
      queryParams.add('instagramFollowersGreaterThan=${params['instagramFollowersGreaterThan']}');
    }
    if (params['distance'] != null) {
      queryParams.add('distance=${params['distance']}');
    }

    url += queryParams.join('&');

    print('Url: $url');

    try {
      final response = await apiServices.getGetApiResponse(url, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
