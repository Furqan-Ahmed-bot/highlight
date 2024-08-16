// ignore_for_file: unnecessary_string_interpolations, unnecessary_brace_in_string_interps

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class AthleteSearchBusinessRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> getAllBusinesses() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.getAllBusinesses,
   
        withToken: true
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

   Future<dynamic> getFavoriteBusinesses() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.getFavoriteBusinesses,
   
        withToken: true
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
  

     Future<dynamic> getPremiumBusinesses() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.getPremiumBusinesses,
   
        withToken: true
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

   Future<dynamic> getSpecificBussinesJob(businessid) async {
    try {
      final response = await apiServices.getGetApiResponse(
        '${AppUrl.getSpecificBussinesJob}=${businessid}',
   
        withToken: true
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

     Future<dynamic> favoriteBussiness(data) async {
    try {
      final response = await apiServices
          .getPostApiResponse(AppUrl.addBussinessToFavorite, data ,  withHeader: true,);
          
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  


}
