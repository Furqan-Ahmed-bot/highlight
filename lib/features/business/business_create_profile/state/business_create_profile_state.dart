import 'dart:io';

class BusinessCreateProfileState {
  DateTime? dob;
  File? profilePicture;
  String? selectedIndustry;

  BusinessCreateProfileState({
    this.profilePicture,
    this.dob,
    this.selectedIndustry,
  });

  BusinessCreateProfileState copyWith({
    File? profilePicture,
    String? selectedIndustry,
    DateTime? dob,
  }) {
    return BusinessCreateProfileState(
      dob: dob ?? this.dob,
      profilePicture: profilePicture ?? this.profilePicture,
      selectedIndustry: selectedIndustry ?? this.selectedIndustry,
    );
  }
}
