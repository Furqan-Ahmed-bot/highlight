// ignore_for_file: unnecessary_brace_in_string_interps, unused_local_variable, avoid_print

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class ChatsRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> getAllChats() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.getAllChats, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllGroups() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.getAllGroups, withToken: true);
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

  Future<dynamic> createMessageWithAttachments(chatid, Map<String, String> data, dynamic file) async {
    try {
      final response =
          await apiServices.getPostMulitpartApiResponse('${AppUrl.createChat}/${chatid}', data, files: file, withHeader: true, key: "attachments");
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllMessages(chatId) async {
    try {
      final response = await apiServices.getGetApiResponse('${AppUrl.createChat}/${chatId}', withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> createShedule(dynamic data) async {
    try {
      final response = await apiServices.getPostApiResponse(
        AppUrl.createShedule,
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllSchedules() async {
    try {
      final response = await apiServices.getGetApiResponse(AppUrl.createShedule, withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getAllgroupMembers(chatId) async {
    try {
      final response = await apiServices.getGetApiResponse('${AppUrl.createChat}/${chatId}/participants', withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> getNonParticipants(chatId) async {
    try {
      final response = await apiServices.getGetApiResponse('${AppUrl.createChat}/${chatId}/non-participants', withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> removeGroupMembers(dynamic data, chatid) async {
    try {
      final response = await apiServices.getPostApiResponse(
        '${AppUrl.removeGroupMembers}/${chatid}/remove-members',
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> addGroupMembers(dynamic data, chatid) async {
    try {
      final response = await apiServices.getPostApiResponse(
        '${AppUrl.removeGroupMembers}/${chatid}/add-members',
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> editGroup(dynamic data, chatid) async {
    try {
      final response = await apiServices.getPatchApiResponse(
        '${AppUrl.removeGroupMembers}/${chatid}',
        data,
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> deletGroup(chatid) async {
    try {
      final response = await apiServices.getDeleteApiResponse(
        '${AppUrl.removeGroupMembers}/${chatid}',
        withHeader: true,
      );
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> searchSchedules(startDate, endDate) async {
    print('${AppUrl.createShedule}?dateRange=${startDate}_${endDate}');
    try {
      final response = await apiServices.getGetApiResponse('${AppUrl.createShedule}?dateRange=${startDate}_${endDate}', withToken: true);
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
}
