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

  // Future<dynamic> loginWithEmail(dynamic data) async {
  //   try {
  //     final response =
  //         await apiServices.getPostApiResponse(AppUrl.loginByEmail, data);
  //     return response;
  //   } on Exception catch (e) {
  //     G.Log(e);
  //     rethrow;
  //   }
  // }

  // Future<dynamic> resendOtpApi(dynamic data) async {
  //   try {
  //     final response =
  //         await apiServices.getPostApiResponse(AppUrl.resendOtp, data);
  //     return response;
  //   } on Exception catch (e) {
  //     G.Log(e);
  //     rethrow;
  //   }
  // }

  // Future<dynamic> verifyOtpApi(dynamic data) async {
  //   try {
  //     final response =
  //         await apiServices.getPostApiResponse(AppUrl.verifyOtp, data);
  //     return response;
  //   } on Exception catch (e) {
  //     G.Log(e);
  //     rethrow;
  //   }
  // }

  // Future<dynamic> uploadProfilePicture(File file) async {
  //   try {
  //     final response = await apiServices.getPostMulitpartApiResponse(
  //       AppUrl.uploadProfilePicture,
  //       {},
  //       files: [file],
  //       withHeader: true,
  //     );
  //     return response;
  //   } on Exception catch (e) {
  //     G.Log(e);
  //     rethrow;
  //   }
  // }

  // Future<dynamic> getMyProfile() async {
  //   try {
  //     final response = await apiServices.getGetApiResponse(
  //       AppUrl.getMyProfile,
  //       withToken: true,
  //     );
  //     return response;
  //   } on Exception catch (e) {
  //     G.Log(e);
  //     rethrow;
  //   }
  // }
}
