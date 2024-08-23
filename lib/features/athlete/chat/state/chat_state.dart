

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

class ChatState {
  List<dynamic> allChats;
  List<dynamic> allGroups;
  List<dynamic> addAndRemoveMembers;
   List<dynamic> allMessages;
   final List<File?> media;
  bool loading;
  bool secondaryLoder;

  ChatState({
    this.allChats = const [],
    this.allGroups = const [],
    this.addAndRemoveMembers = const [],
    this.allMessages = const [],
    this.media = const [],
    this.loading = false,
    this.secondaryLoder = false,

  });

  ChatState copyWith({

    List<dynamic>? allChats,
    List<dynamic>? allGroups,
    List<dynamic>? addAndRemoveMembers,
    List<dynamic>? allMessages,
     List<File?>? media,
    bool? loading,
    bool? secondaryLoder,

  }) {
    return ChatState(
      allChats: allChats ?? this.allChats,
      allGroups: allGroups ?? this.allGroups,
      addAndRemoveMembers: addAndRemoveMembers ?? this.addAndRemoveMembers,
      allMessages: allMessages ?? this.allMessages,
      media: media ?? this.media,
      loading: loading ?? this.loading,
    );
  }
}
