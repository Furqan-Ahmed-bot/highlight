import 'dart:io';
import 'package:highlight/model/athelete_model.dart';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfileState {
  File? profilePicture;
  File? resume;
  File? coverLetter;
  final DateTime? dob;
  final String? gender;
  final String? selectedSport;
  final int? selectedSportId;
  final String? selectedSkillLevel;
  final List<AthleticAchievment> achievements;
  final List<File?> media;
  List<dynamic> imageList;
  List<dynamic> allSports;
  List<String> allSportNames;

  AthleteModel? atheletedata;

  AthleteCreateProfileState({
    this.dob,
    this.selectedSport,
    this.selectedSportId,
    this.selectedSkillLevel,
    this.profilePicture,
    this.resume,
    this.gender,
    this.coverLetter,
    this.media = const [],
    this.achievements = const [],
    this.atheletedata,
    this.imageList = const [],
    this.allSports = const [],
    this.allSportNames = const [],
  });

  AthleteCreateProfileState copyWith(
      {File? profilePicture,
      dynamic resume,
      dynamic coverLetter,
      String? selectedSport,
      int? selectedSportId,
      String? gender,
      String? selectedSkillLevel,
      DateTime? dob,
      List<AthleticAchievment>? achievements,
      List<File?>? media,
      AthleteModel? atheletedata,
      List<dynamic>? imageList,
      List<dynamic>? allSports,
      List<String>? allSportNames,
      }) {
    return AthleteCreateProfileState(
        profilePicture: profilePicture ?? this.profilePicture,
        dob: dob ?? this.dob,
        gender: gender ?? this.gender,
        selectedSport: selectedSport ?? this.selectedSport,
        selectedSportId: selectedSportId ?? this.selectedSportId,
        selectedSkillLevel: selectedSkillLevel ?? this.selectedSkillLevel,
        achievements: achievements ?? this.achievements,
        media: media ?? this.media,
        resume: resume == 'null' ? null : resume ?? this.resume,
        coverLetter:
            coverLetter == 'null' ? null : coverLetter ?? this.coverLetter,
        atheletedata: atheletedata ?? this.atheletedata,
        imageList: imageList ?? this.imageList,
        allSports: allSports ?? this.allSports,
        allSportNames: allSportNames ?? this.allSportNames,
        );
  }
}
