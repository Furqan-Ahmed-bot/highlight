import 'dart:io';

abstract class BaseApiServices {
  Future<dynamic> getGetApiResponse(String url, {bool withToken = false});
  Future<dynamic> getPostApiResponse(String url, dynamic data,
      {withHeader = false});
  Future<dynamic> getPatchApiResponse(String url, dynamic data,
      {withHeader = false});
  Future<dynamic> getDeleteApiResponse(String url,
      {dynamic data, withHeader = false});
  Future<dynamic> getPostMulitpartApiResponse(
      String url, Map<String, String> data,
      {List<File>? files, String key, withHeader = false});
       Future<dynamic> getPatchMulitpartApiResponse(
      String url, Map<String, String> data,
      {List<File>? files, String key, withHeader = false});
}
