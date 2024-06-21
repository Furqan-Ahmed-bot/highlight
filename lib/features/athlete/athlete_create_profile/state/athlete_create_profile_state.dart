import 'dart:io';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfileState {
  final int currentTabIndex;
  final bool isRemeber;
  File? profilePicture;
  File? resume;
  File? coverLetter;
  final DateTime? dob;
  final String? selectedSport;
  final String? selectedSkillLevel;
  final List<AthleticAchievment> achievements;
  final List<File?> media;
  final OTPFor otpFor;
  final List<String> signTabs = [
    AppStrings.signIn,
    AppStrings.signUp,
  ];

  AthleteCreateProfileState({
    this.currentTabIndex = 0,
    this.isRemeber = true,
    this.dob,
    this.selectedSport,
    this.selectedSkillLevel,
    this.profilePicture,
    this.resume,
    this.coverLetter,
    this.otpFor = OTPFor.signUp,
    this.media = const [],
    this.achievements = const [],
  });

  AthleteCreateProfileState copyWith({
    int? currentTabIndex,
    bool? isRemeber,
    File? profilePicture,
    dynamic resume,
    dynamic coverLetter,
    String? selectedSport,
    String? selectedSkillLevel,
    DateTime? dob,
    OTPFor? otpFor,
    List<AthleticAchievment>? achievements,
    List<File?>? media,
  }) {
    return AthleteCreateProfileState(
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      isRemeber: isRemeber ?? this.isRemeber,
      profilePicture: profilePicture ?? this.profilePicture,
      dob: dob ?? this.dob,
      selectedSport: selectedSport ?? this.selectedSport,
      selectedSkillLevel: selectedSkillLevel ?? this.selectedSkillLevel,
      achievements: achievements ?? this.achievements,
      media: media ?? this.media,
      otpFor: otpFor ?? this.otpFor,
      resume: resume == 'null' ? null : resume ?? this.resume,
      coverLetter:
          coverLetter == 'null' ? null : coverLetter ?? this.coverLetter,
    );
  }
}
