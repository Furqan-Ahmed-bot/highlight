// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AuthState {
  final UserType userType;
  final int currentTabIndex;
  final bool isRemeber;
  File? profilePicture;
  File? resume;
  File? coverLetter;
  final DateTime? dob;
  final String? selectedSport;
  final String? selectedYear;
  final List<AthleticAchievment> achievements;
  final List<File?> media;
  final OTPFor otpFor;
  final List<String> signTabs = [
    AppStrings.signIn,
    AppStrings.signUp,
  ];

  AuthState({
    required this.userType,
    this.currentTabIndex = 0,
    this.isRemeber = true,
    this.dob,
    this.selectedSport,
    this.selectedYear,
    this.profilePicture,
    this.resume,
    this.coverLetter,    
    this.otpFor = OTPFor.signUp,    
    this.media = const [],
    this.achievements = const [],
  });

  AuthState copyWith({
    UserType? userType,
    int? currentTabIndex,
    bool? isRemeber,
    File? profilePicture,
    dynamic resume,
    dynamic coverLetter,
    String? selectedSport,
    String? selectedYear,
    DateTime? dob,
    OTPFor? otpFor,
    List<AthleticAchievment>? achievements,
    List<File?>? media,
  }) {
    return AuthState(
      userType: userType ?? this.userType,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      isRemeber: isRemeber ?? this.isRemeber,
      profilePicture: profilePicture ?? this.profilePicture,
      dob: dob ?? this.dob,
      selectedSport: selectedSport ?? this.selectedSport,
      selectedYear: selectedYear ?? this.selectedYear,
      achievements: achievements ?? this.achievements,
      media: media ?? this.media,
      otpFor: otpFor ?? this.otpFor,
      resume: resume == 'null' ? null :  resume ?? this.resume,
      coverLetter: coverLetter == 'null' ? null : coverLetter  ?? this.coverLetter,
    );
  }
}
