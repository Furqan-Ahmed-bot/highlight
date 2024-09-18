import 'package:highlight/resources/basic_export.dart';

class AuthRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> register(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.register,
        data,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> forgotPassword(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.forgotPassword,
        data,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> resetPassword(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.resetPassword,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> resendOtp(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.resendOtp,
        data,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> verifyOtp(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.verifyOtp,
        data,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> login(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.login,
        data,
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


  Future<dynamic> updateFcm(data) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        AppUrl.myProfile,
        data,
        withHeader: true
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }



   Future<dynamic> changePassword(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.changepassword,
        data,
        withHeader: true
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

}
