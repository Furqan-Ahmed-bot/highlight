// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_null_comparison

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class BuisnessJobRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> createjob(dynamic data, File file, {is_draft}) async {
    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        is_draft == null ? AppUrl.businessJob : ('${AppUrl.businessJob}?is_draft=${is_draft}'),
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

  Future<dynamic> editjob(dynamic data, jobId, file) async {
    try {
      if (file != null) {
        final response = await apiServices.getPatchMulitpartApiResponse(
          '${AppUrl.deleteJob}/${jobId}',
          data,
          files: [file],
          key: "banner",
          withHeader: true,
        );

        return response;
      } else {
        final response = await apiServices.getPatchMulitpartApiResponse(
          '${AppUrl.deleteJob}/${jobId}',
          data,
          withHeader: true,
        );

        return response;
      }
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> publishjob(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.publishJob,
        data,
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
      final response = await apiServices.getGetApiResponse(AppUrl.geAllJobs, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllSports() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.geAllSports, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllJobAlerts(params) async {
    try {
      final response =
          await apiServices.getGetApiResponse(params.isNotEmpty ? '${AppUrl.getJobsAlert}?status=${params}' : AppUrl.getJobsAlert, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getSpecificJobAlerts(params, jobid) async {
    try {
      final response = await apiServices
          .getGetApiResponse(params.isNotEmpty ? '${AppUrl.getJobsAlert}?status=${params}&jobId=${jobid}' : AppUrl.getJobsAlert, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> changeJobApplicationStatus(data, id) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        "${AppUrl.changeApplicationStatus}/${id}",
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> deleteJob(jobId) async {
    try {
      final response = await apiServices.getDeleteApiResponse('${AppUrl.deleteJob}/${jobId}', withHeader: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getJobById(jobId) async {
    try {
      final response = await apiServices.getGetApiResponse('${AppUrl.getJobs}/${jobId}', withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> giveRating(data, id) async {
    try {
      final response = await apiServices.getPostApiResponse(
        "${AppUrl.AllAthletes}/${id}/rate",
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
