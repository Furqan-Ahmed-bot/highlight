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
}
