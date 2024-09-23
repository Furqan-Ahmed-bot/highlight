// ignore_for_file: avoid_print

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class AllJobsRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> getAllJobs() async {
    try {
      final response =
          await apiServices.getGetApiResponse(AppUrl.getJobs, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getSingleJobs(id) async {
    try {
      final response = await apiServices
          .getGetApiResponse('${AppUrl.getJobs}/$id', withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> saveJob(data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.saveJob,
        data,
        withHeader: true,
      );

      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> applyjob(data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.applyJob,
        data,
        withHeader: true,
      );

      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

    Future<dynamic> markascomplete(jobid) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        '${AppUrl.getongoing}/$jobid/complete',
        {},
        withHeader: true,
      );

      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }


  Future<dynamic> getSavedJobs() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.getsavedJobs,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAppliedJobs() async {
    try {
      final response = await apiServices
          .getGetApiResponse(AppUrl.getappliedJobs, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getongoingJobs() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.getongoing,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getclosedJobs() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.getclosedJobs,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getFilteredJobs(Map<String, dynamic> params) async {
    String url = '${AppConfig.baseUrl}jobs?';
    List<String> queryParams = [];
    // if (params['jobType'] != null) {
    //   queryParams.add('jobType=${params['jobType']}');
    // }
    if (params['datePosted'].isNotEmpty) {
      queryParams.add('datePosted=${params['datePosted']}');
    }
    if (params['minimumCompensation'].isNotEmpty) {
      queryParams.add('minimumCompensation=${params['minimumCompensation']}');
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

  Future<dynamic> hideJob(data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.hideJob,
        data,
        withHeader: true,
      );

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

  Future<dynamic> uploadTaxData(data) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        AppUrl.uploadTax,
        data,
        withHeader: true,
      );

      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getTaxData() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.uploadTax,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
