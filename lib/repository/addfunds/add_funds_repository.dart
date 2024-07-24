import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class AddFundsRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> addFundsToWallet(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.businessJob,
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
