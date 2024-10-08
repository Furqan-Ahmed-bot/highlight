// ignore_for_file: unnecessary_this

import 'dart:io';
import 'package:highlight/model/athelete_model.dart';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfileState {
  bool loading;
  File? profilePicture;
  File? resume;
  File? coverLetter;
  final DateTime? dob;
  final String? gender;
  final String? selectedSport;
  final String? selectedUniversity;
  final int? selectedSportId;
  final int? selectedUniversityId;
  final String? selectedSkillLevel;
  final List<AthleticAchievment> achievements;
  final List<File?> media;
  List<dynamic> imageList;
  List<dynamic> allSports;
  List<String> allSportNames;
  List<dynamic> allUniversities;
  List<String> allUniversitiesNames;
  List<dynamic> filteredUniversityData;
  List selectedUniversities;
  AthleteModel? atheletedata;

  AthleteCreateProfileState(
      {this.loading = false,
      this.dob,
      this.selectedSport,
      this.selectedUniversity,
      this.selectedSportId,
      this.selectedUniversityId,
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
      this.allUniversitiesNames = const [],
      this.allUniversities = const [],
      this.filteredUniversityData = const [],
      this.selectedUniversities = const []});

  AthleteCreateProfileState copyWith(
      {bool? loading,
      File? profilePicture,
      dynamic resume,
      dynamic coverLetter,
      String? selectedSport,
      String? selectedUniversity,
      int? selectedSportId,
      int? selectedUniversityId,
      String? gender,
      String? selectedSkillLevel,
      DateTime? dob,
      List<AthleticAchievment>? achievements,
      List<File?>? media,
      AthleteModel? atheletedata,
      List<dynamic>? imageList,
      List<dynamic>? allSports,
      List<String>? allSportNames,
      List<dynamic>? allUniversities,
      List<String>? allUniversitiesNames,
      List<dynamic>? filteredUniversityData,
      List? selectedUniversities}) {
    return AthleteCreateProfileState(
        loading: loading ?? this.loading,
        profilePicture: profilePicture ?? this.profilePicture,
        dob: dob ?? this.dob,
        gender: gender ?? this.gender,
        selectedSport: selectedSport ?? this.selectedSport,
        selectedUniversity: selectedUniversity ?? this.selectedUniversity,
        selectedSportId: selectedSportId ?? this.selectedSportId,
        selectedUniversityId: selectedUniversityId ?? this.selectedUniversityId,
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
        allUniversities: allUniversities ?? this.allUniversities,
        allUniversitiesNames: allUniversitiesNames ?? this.allUniversitiesNames,
        filteredUniversityData:
            filteredUniversityData ?? this.filteredUniversityData,
        selectedUniversities:
            selectedUniversities ?? this.selectedUniversities);
  }
}
