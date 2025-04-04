// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

class ChatState {
  List<dynamic> allChats;
  List<dynamic> allGroups;
  List<dynamic> addAndRemoveMembers;
  List<dynamic> allMessages;
  List<dynamic> upcomingSchedules;
  List<dynamic> pastSchedules;
  List<dynamic> allGroupMembers;
  List<dynamic> allNonParticipants;
  List<dynamic> filteredpastShedule;
  List<dynamic> filteredupcomingShedule;
  final List<File?> media;
  bool loading;
  bool secondaryLoder;
  bool isFiltered;
  bool ismessageSend;
  ChatState({
    this.allChats = const [],
    this.allGroups = const [],
    this.addAndRemoveMembers = const [],
    this.allMessages = const [],
    this.upcomingSchedules = const [],
    this.pastSchedules = const [],
    this.allGroupMembers = const [],
    this.allNonParticipants = const [],
    this.filteredpastShedule = const [],
    this.filteredupcomingShedule = const [],
    this.media = const [],
    this.loading = false,
    this.secondaryLoder = false,
    this.isFiltered = false,
    this.ismessageSend = false,
  });

  ChatState copyWith({
    List<dynamic>? allChats,
    List<dynamic>? allGroups,
    List<dynamic>? addAndRemoveMembers,
    List<dynamic>? allMessages,
    List<dynamic>? upcomingSchedules,
    List<dynamic>? pastSchedules,
    List<dynamic>? allGroupMembers,
    List<dynamic>? allNonParticipants,
    List<dynamic>? filteredpastShedule,
    List<dynamic>? filteredupcomingShedule,
    List<File?>? media,
    bool? loading,
    bool? ismessageSend,
    bool? secondaryLoder,
    bool? isFiltered,
  }) {
    return ChatState(
        allChats: allChats ?? this.allChats,
        allGroups: allGroups ?? this.allGroups,
        addAndRemoveMembers: addAndRemoveMembers ?? this.addAndRemoveMembers,
        allMessages: allMessages ?? this.allMessages,
        upcomingSchedules: upcomingSchedules ?? this.upcomingSchedules,
        pastSchedules: pastSchedules ?? this.pastSchedules,
        allGroupMembers: allGroupMembers ?? this.allGroupMembers,
        allNonParticipants: allNonParticipants ?? this.allNonParticipants,
        filteredpastShedule: filteredpastShedule ?? this.filteredpastShedule,
        filteredupcomingShedule: filteredupcomingShedule ?? this.filteredupcomingShedule,
        media: media ?? this.media,
        loading: loading ?? this.loading,
        secondaryLoder: secondaryLoder ?? this.secondaryLoder,
        isFiltered: isFiltered ?? this.isFiltered,
        ismessageSend: ismessageSend ?? this.ismessageSend);
  }
}
