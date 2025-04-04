// ignore_for_file: unused_local_variable, unnecessary_brace_in_string_interps, avoid_print, no_leading_underscores_for_local_identifiers

import 'dart:io';

import 'package:highlight/features/athlete/athlete_jobs/state/athelete_job_state.dart';
import 'package:highlight/features/business/business_home_fragment/state/business_home_state.dart';
import 'package:highlight/repository/business/all_athlete_repository.dart';
import 'package:highlight/resources/basic_export.dart';
import '../../../../repository/athlete/all_jobs_repository.dart';
import '../../../../repository/chats/chats_repository.dart';
import '../state/chat_state.dart';

class ChatProvider extends StateNotifier<ChatState> {
  final ChatsRepository repo;

  ChatProvider({
    required this.repo,
  }) : super(ChatState());

  Future<dynamic> getAllChats() async {
    state = state.copyWith(loading: true);
    await repo.getAllChats().then((res) {
      G.Log(res);
      final data = res["data"];
      state = state.copyWith(
        allChats: data,
        loading: false,
      );
      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  void updateChatWithNewMessage(dynamic newMessage) {
    if (newMessage['type'] == "GROUP") {
      final updatedGroups = [...state.allGroups];
      updatedGroups.removeWhere((chat) => chat['id'] == newMessage['id']);

      updatedGroups.insert(0, newMessage);

      state = state.copyWith(allGroups: updatedGroups);
    } else {
      final updatedChats = [...state.allChats];

      updatedChats.removeWhere((chat) => chat['id'] == newMessage['id']);

      updatedChats.insert(0, newMessage);

      state = state.copyWith(allChats: updatedChats);
    }
  }

  Future<dynamic> getAllGroups() async {
    state = state.copyWith(loading: true);
    await repo.getAllGroups().then((res) {
      G.Log(res);
      final data = res["data"];
      state = state.copyWith(
        allGroups: data,
        loading: false,
      );
      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  addAndRemoveGroupMembers(id) {
    if (state.addAndRemoveMembers.contains(id)) {
      List updatedList = List.from(state.addAndRemoveMembers)..remove(id);
      state = state.copyWith(addAndRemoveMembers: updatedList);
    } else {
      List updatedList = List.from(state.addAndRemoveMembers)..add(id);
      state = state.copyWith(addAndRemoveMembers: updatedList);
    }
    print('groupMembers ${state.addAndRemoveMembers}');
  }

  Future<void> createGroup(groupName, context) async {
    state = state.copyWith(loading: true);

    var data = {"name": groupName, "participants": state.addAndRemoveMembers};

    await repo.createGroup(data).then((res) {
      if (res['status']['success'] == true) {
        state = state.copyWith(loading: false);
        Navigator.popAndPushNamed(
          context,
          RouteName.businessGroupChat,
          arguments: MyArguments(data: res['data']['id'], otherData: res['data']['name']),
        );

        Future.delayed(
          const Duration(seconds: 2),
          () {
            getAllGroups();
          },
        );
      } else {
        state = state.copyWith(loading: false);
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<void> createChatRoom(athleteId, context, {name}) async {
    Utils.loader(context);
    var data = {"athleteId": athleteId};

    await repo.createChatRoom(data).then((res) {
      if (res['status']['success'] == true) {
        Navigator.popAndPushNamed(
          context,
          RouteName.businessSingleChat,
          arguments: MyArguments(data: res['data']['id'], otherData: name),
        );
      } else {
        Navigator.pop(context);
        Utils.errorSnack(
          context: context,
          message: AppStrings.somethingWentWrong,
        );
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      Navigator.pop(context);
      state = state.copyWith(loading: false);
      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<void> createChat(chatid, message, context) async {
    var data = {"content": message};
    await repo.createMessage(chatid, data).then((res) {
      if (res['status']['success'] == true) {
        List msgs = List.from(state.allMessages)
          ..add({
            'content': message,
            'createdAt': DateTime.now(),
            //  'senderId' : res['data']['senderId']
          });

        print('msgs List  ${msgs}');

        state = state.copyWith(allMessages: msgs);

        print('AllMsgs ${state.allMessages}');
      } else {}
      G.Log(res);
    }).onError((error, stackTrace) {
      // Navigator.pop(context);
      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<void> createChatwithMessages(chatid, message, context, userid) async {
    state = state.copyWith(ismessageSend: true);
    final Map<String, String> data = {"content": message.toString()};
    final List<File> media = state.media.where((e) => e != null).cast<File>().toList();

    await repo.createMessageWithAttachments(chatid, data.isNotEmpty ? data : {'content': 'dummy'}, media.isNotEmpty ? media : null).then((res) {
      if (res['status']['success'] == true) {
        G.Log(res);

        if (media.isNotEmpty) {
          List msgs = List.from(state.allMessages)
            ..insert(0, {
              'senderId': userid,
              'content': 'attachment',
              'attachment': res['data'],
              'createdAt': DateTime.now(),
            });

          state = state.copyWith(allMessages: msgs);
        } else {
          List msgs = List.from(state.allMessages)
            ..insert(0, {
              "senderId": userid,
              'content': message,
              'createdAt': DateTime.now(),
              //  'senderId' : res['data']['senderId']
            });

          print('msgs List  ${msgs}');

          state = state.copyWith(allMessages: msgs);
        }
        state = state.copyWith(media: []);
        state = state.copyWith(ismessageSend: false);
      } else {
        state = state.copyWith(ismessageSend: false);
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      state = state.copyWith(ismessageSend: false);
      // Navigator.pop(context);
      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  void updateNewMessage(dynamic newMessage) {
    final updatedChats = [...state.allMessages];
    updatedChats.insert(0, newMessage);

    // Reverse the updatedChats list and convert it back to a list
    // final reversedUpdatedChats = updatedChats.reversed.toList();

    // Update the state with the reversed list
    state = state.copyWith(allMessages: updatedChats);
  }

  Future<dynamic> getAllMessages(chatId) async {
    state = state.copyWith(loading: true);
    await repo.getAllMessages(chatId).then((res) {
      G.Log(res);
      final data = res["data"]['Messages'];
      state = state.copyWith(
        allMessages: data,
        loading: false,
      );
      G.Log(data);
      print('dataaaaaaa  ${data}');
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<void> createShedule(data, context) async {
    Utils.loader(context);
    await repo.createShedule(data).then((res) {
      if (res['status']['success'] == true) {
        Navigator.pop(context);
        Navigator.pop(context);
        Utils.successBar(
          context: context,
          message: 'Meeting Created Successfully',
        );
      } else {
        Navigator.pop(context);
        Utils.errorSnack(
          context: context,
          message: AppStrings.somethingWentWrong,
        );
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      Navigator.pop(context);

      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<dynamic> getAllShedules() async {
    state = state.copyWith(loading: true);
    await repo.getAllSchedules().then((res) {
      G.Log(res);
      final data = res["data"];
      state = state.copyWith(
        upcomingSchedules: data['upcomingSchedules'],
        pastSchedules: data['pastSchedules'],
        filteredpastShedule: data['pastSchedules'],
        filteredupcomingShedule: data['upcomingSchedules'],
        loading: false,
      );
      G.Log(data);
      print('dataaaaaaa  ${data}');
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  searchFilteredAthlete(query, index) {
    if (index == 0) {
      state.upcomingSchedules = state.filteredupcomingShedule;

      if (query.isEmpty) {
        state = state.copyWith(upcomingSchedules: state.upcomingSchedules);
      } else {
        state =
            state.copyWith(upcomingSchedules: state.filteredupcomingShedule.where((item) => (item['agenda'].toLowerCase()).contains(query)).toList());
      }
    } else {
      state.pastSchedules = state.filteredpastShedule;
      if (query.isEmpty) {
        state = state.copyWith(upcomingSchedules: state.upcomingSchedules);
      } else {
        state =
            state.copyWith(pastSchedules: state.filteredupcomingShedule.where((item) => (item['fullName'].toLowerCase()).contains(query)).toList());
      }
    }
  }

  Future<dynamic> searchShedule(startDate, endDate, context, index) async {
    state = state.copyWith(isFiltered: true);
    await repo.searchSchedules(startDate, endDate).then((res) {
      G.Log(res);
      final data = res["data"];
      Navigator.pop(context);
      List temList = [];
      if (index == 0) {
        temList = data['upcomingSchedules'];

        state = state.copyWith(upcomingSchedules: temList);
      } else {
        temList = data['pastSchedules'];

        state = state.copyWith(pastSchedules: temList);
      }

      return data;
    }).onError((error, stackTrace) {
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<dynamic> clearFilter(context, index) async {
    state = state.copyWith(isFiltered: false);
    if (index == 0) {
      state = state.copyWith(upcomingSchedules: state.filteredupcomingShedule);
    } else {
      state = state.copyWith(pastSchedules: state.filteredpastShedule);
    }
  }

  Future<dynamic> getAllGroupMembers(chatId) async {
    state = state.copyWith(loading: true);
    await repo.getAllgroupMembers(chatId).then((res) {
      G.Log(res);
      final data = res["data"];
      state = state.copyWith(
        allGroupMembers: data,
        loading: false,
      );
      G.Log(data);
      print('dataaaaaaa  ${data}');
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<dynamic> getNonParticipants(chatId) async {
    state = state.copyWith(loading: true);
    await repo.getNonParticipants(chatId).then((res) {
      G.Log(res);
      final data = res["data"];
      state = state.copyWith(
        allNonParticipants: data,
        loading: false,
      );
      G.Log(data);
      print('dataaaaaaa  ${data}');
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<void> removeGroupMembers(memberid, context, chatid) async {
    var data = {
      'memberIds': [memberid]
    };

    await repo.removeGroupMembers(data, chatid).then((res) {
      if (res['status']['success'] == true) {
        G.Log('Removed Successfully');
      } else {
        Utils.errorSnack(
          context: context,
          message: AppStrings.somethingWentWrong,
        );
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      Navigator.pop(context);

      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<void> addGroupMembers(memberid, context, chatid) async {
    var data = {
      'memberIds': [memberid]
    };

    await repo.addGroupMembers(data, chatid).then((res) {
      if (res['status']['success'] == true) {
        G.Log('Removed Successfully');
      } else {
        Utils.errorSnack(
          context: context,
          message: AppStrings.somethingWentWrong,
        );
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      Navigator.pop(context);

      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<void> editGroup(groupname, chatid, context) async {
    state = state.copyWith(secondaryLoder: true);
    var data = {'name': groupname};

    await repo.editGroup(data, chatid).then((res) {
      if (res['status']['success'] == true) {
        state = state.copyWith(secondaryLoder: false);
        getAllGroups();
        Navigator.pop(context);
        Navigator.pop(context);
        Navigator.pop(context);
        Utils.successBar(context: context, message: 'Group Edited Successfully');
      } else {
        state = state.copyWith(secondaryLoder: false);
        Utils.errorSnack(
          context: context,
          message: AppStrings.somethingWentWrong,
        );
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      Navigator.pop(context);
      state = state.copyWith(secondaryLoder: false);
      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  deleteGroup(chatId, context) async {
    await repo.deletGroup(chatId).then((res) {
      if (res['status']['success'] == true) {
        G.Log('Removed Successfully');
        removeGroupyId(chatId);
        Navigator.pop(context);
        Navigator.pop(context);
        Navigator.pop(context);
      } else {
        Utils.errorSnack(
          context: context,
          message: AppStrings.somethingWentWrong,
        );
      }
      G.Log(res);
    }).onError((error, stackTrace) {
      Navigator.pop(context);

      G.Log(error);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  void removeGroupyId(id) {
    print('ID to remove: $id');

    final updatedGroup = state.allGroups.where((job) => job['id'] != id).toList();

    state = state.copyWith(allGroups: updatedGroup);

    print('Jobs after removal: ${state.allGroups.map((job) => job['id']).toList()}');
  }

  clearMediaList() {
    state = state.copyWith(media: []);
  }

  void addImages({
    required List<File?> files,
  }) {
    List<File?> _files = [...state.media];
    _files.addAll(files);
    state = state.copyWith(media: _files);
  }

  void removeImage({
    int? index,
  }) {
    if (index != null) {
      List<File?> _media = [...state.media];
      _media.removeAt(index);
      state = state.copyWith(media: _media);
    }
  }
}

final StateNotifierProvider<ChatProvider, ChatState> chatsProvider = StateNotifierProvider((ref) => ChatProvider(repo: ChatsRepository()));
