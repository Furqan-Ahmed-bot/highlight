// ignore_for_file: override_on_non_overriding_member

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:highlight/resources/basic_export.dart';

class NetworkApiService extends BaseApiServices {
  dynamic header({String? t}) => (t == null || t == "")
      ? {
          'Content-Type': 'application/json',
        }
      : {
          "Authorization": t,
          'Content-Type': 'application/json',
        };

  @override
  Future getGetApiResponse(String url, {bool withToken = false}) async {
    dynamic responseJson;
    var headers = header(
        t: withToken
            ? UserAuth.token.isNotEmpty
                ? AppUrl.tempApiToken(UserAuth.token)
                : AppUrl.tempApiToken(authToken)
            : null);
    G.Log("api Url $url");
    G.Log("headers $headers");
    try {
      http.Response response =
          await http.get(Uri.parse(url), headers: headers).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw FetchDataException("Bad Internet Connection Timeout");
        },
      );
      G.Log("response status code${response.statusCode}");
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    }

    return responseJson;
  }

  @override
  Future getPostApiResponse(String url, dynamic data,
      {withHeader = false}) async {
    dynamic responseJson;
    G.Log(jsonEncode(data));
    try {
      if (withHeader) {
        G.Log("api Url $url");
        G.Log("headers ${header(t: AppUrl.tempApiToken(UserAuth.token))}");

        http.Response response = await http.post(Uri.parse(url),
            body: jsonEncode(data),
            headers: header(t: AppUrl.tempApiToken(UserAuth.token)));
        responseJson = returnResponse(response);
        G.Log("response statusCode ${response.statusCode}");
        // G.Log(response.statusCode);
      } else {
        G.Log("api Url $url");

        http.Response response = await http.post(Uri.parse(url),
            body: jsonEncode(data), headers: header());
        responseJson = returnResponse(response);
      }
    } on SocketException {
      throw FetchDataException(" No Internet Connection");
    }

    return responseJson;
  }

  @override
  Future getPatchApiResponse(String url, dynamic data,
      {withHeader = false}) async {
    dynamic responseJson;
    G.Log(jsonEncode(data));
    try {
      if (withHeader) {
        G.Log("api Url $url");
        G.Log(
            "headers ${header(t: UserAuth.token.isNotEmpty ? AppUrl.tempApiToken(UserAuth.token) : AppUrl.tempApiToken(authToken))}");

        http.Response response = await http.patch(Uri.parse(url),
            body: jsonEncode(data),
            headers: header(t: AppUrl.tempApiToken(UserAuth.token)));
        responseJson = returnResponse(response);
        G.Log("response statusCode ${response.statusCode}");
        // G.Log(response.statusCode);
      } else {
        G.Log("api Url $url");

        http.Response response = await http.post(Uri.parse(url),
            body: jsonEncode(data), headers: header());
        responseJson = returnResponse(response);
      }
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    }

    return responseJson;
  }

  @override
  Future getDeleteApiResponse(String url,
      {dynamic data, withHeader = false}) async {
    dynamic responseJson;

    try {
      if (withHeader) {
        http.Response response = await http.delete(Uri.parse(url),
            // body: data,
            headers: header(t: AppUrl.tempApiToken(UserAuth.token)));
        responseJson = returnResponse(response);
      } else {
        http.Response response = await http.post(Uri.parse(url), body: data);
        responseJson = returnResponse(response);
      }
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    }

    return responseJson;
  }

  @override
  Future getPostMulitpartApiResponse(String url, Map<String, String> data,
      {List<File>? files, String key = 'profile', withHeader = false}) async {
    dynamic responseJson;
    var headers = header(
        t: withHeader
            ? AppUrl.tempApiToken(AuthPreferences.getAuthToken())
            : null);

    G.Log("api Url $url");
    G.Log("api headers $headers");

    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));

      if (data != {}) {
        request.fields.addAll(data);
      }

      if (files != null) {
        for (var element in files) {
          request.files
              .add(await http.MultipartFile.fromPath(key, element.path));
        }
      }
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      G.Log("response statusCode ${response.statusCode}");
      responseJson = await returnStreamedResponse(response);
    } on SocketException {
      throw FetchDataException(" No Internet Connection");
    }

    return responseJson;
  }

  @override
  Future getPatchMulitpartApiResponse(String url, Map<String, String> data,
      {List<File>? files, String key = 'profile', withHeader = false}) async {
    dynamic responseJson;
    var headers =
        header(t: withHeader ? AppUrl.tempApiToken(UserAuth.token) : null);

    G.Log("api Url $url");
    G.Log("api headers $headers");

    try {
      var request = http.MultipartRequest('PATCH', Uri.parse(url));

      if (data != {}) {
        request.fields.addAll(data);
      }

      if (files != null) {
        for (var element in files) {
          request.files
              .add(await http.MultipartFile.fromPath(key, element.path));
        }
      }
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      G.Log("response statusCode ${response.statusCode}");
      responseJson = await returnStreamedResponse(response);
    } on SocketException {
      throw FetchDataException(" No Internet Connection");
    }

    return responseJson;
  }

  dynamic returnStreamedResponse(http.StreamedResponse response) async {
    switch (response.statusCode) {
      case 200:
        return jsonDecode(await response.stream.bytesToString());
      case 201:
        return jsonDecode(await response.stream.bytesToString());
      case 400:
        throw BadRequestException(await response.stream.bytesToString());
      case 404:
        throw BadRequestException(await response.stream.bytesToString());
      case 401:
        throw UnauthorizedException(await response.stream.bytesToString());
      case 500:
        throw BadRequestException(await response.stream.bytesToString());
      default:
        throw FetchDataException(
            "Error occured while communicating with server with status code of ${response.statusCode}");
    }
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case HttpStatus.ok:
        return jsonDecode(response.body);
      case HttpStatus.created:
        return jsonDecode(response.body);
      case HttpStatus.accepted:
        return jsonDecode(response.body);
      case HttpStatus.badRequest:
        throw BadRequestException(getErrorMessage(response));
      case HttpStatus.unprocessableEntity:
        throw BadRequestException(getErrorMessage(response));
      case HttpStatus.notFound:
        throw BadRequestException(getErrorMessage(response));
      case HttpStatus.unauthorized:
        throw UnauthorizedException(getErrorMessage(response));
      case HttpStatus.internalServerError:
        throw BadRequestException(getErrorMessage(response));
      case HttpStatus.movedTemporarily:
        throw BadRequestException(getErrorMessage(response));
      default:
        throw FetchDataException(
            "Error occured while communicating with server with status code of ${response.statusCode}");
    }
  }

  String getErrorMessage(response) {
    G.Log(response.statusCode);
    if (jsonDecode(response.body)['error'] is String) {
      return jsonDecode(response.body)['error'] as String? ??
          response.body.toString();
    } else {
      return response.body.toString();
    }
  }
}
