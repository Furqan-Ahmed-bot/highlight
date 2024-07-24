import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class BusinessProfileState {
  UserModel? user;
  DateTime? dob;
  File? profilePicture;
  String? selectedIndustry;

  BusinessProfileState({
    this.user,
    this.profilePicture,
    this.dob,
    this.selectedIndustry,
  });

  BusinessProfileState copyWith({
    UserModel? user,
    File? profilePicture,
    String? selectedIndustry,
    DateTime? dob,
  }) {
    return BusinessProfileState(
      user: user ?? this.user,
      dob: dob ?? this.dob,
      profilePicture: profilePicture ?? this.profilePicture,
      selectedIndustry: selectedIndustry ?? this.selectedIndustry,
    );
  }
}
