// ignore_for_file: unnecessary_brace_in_string_interps, unused_local_variable, avoid_print

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class ChatsRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> getAllChats() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.getAllChats,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllGroups() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.getAllGroups,
          withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> createGroup(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.createGroup,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> createChatRoom(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.createChatRoom,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> createMessage(chatid, dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        '${AppUrl.createChat}/${chatid}',
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllMessages(chatId) async {
    try {
      final response = await apiServices
          .getGetApiResponse('${AppUrl.createChat}/${chatId}', withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
