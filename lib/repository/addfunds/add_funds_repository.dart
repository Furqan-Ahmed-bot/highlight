import 'package:highlight/resources/basic_export.dart';

class AddFundsRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> addFundsToWallet(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.addFunds,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getfunds() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.getFunds,
        withToken: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }


    Future<dynamic> stripeConnect() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.stripeConnect,
        withToken: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }


    Future<dynamic> addBank(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.addBank,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

    Future<dynamic> getAllBanks() async {
    try {
      final response = await apiServices.getGetApiResponse(
        AppUrl.getAllBanks,
        withToken: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }


      Future<dynamic> withdrawAmount(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.withdrawAmount,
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
