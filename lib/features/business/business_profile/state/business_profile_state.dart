import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class BusinessProfileState {
  UserModel? user;
  DateTime? dob;
  bool loading;
  File? profilePicture;
  String? selectedIndustry;
  final String? selectedUniversity;
  final int? selectedUniversityID;
  List<dynamic> allUniversities;
  List<dynamic> filteredUniversityData;
  List<String> allUniversitiesNames;
  final int? selectedUniversityId;

  BusinessProfileState({
    this.loading = false,
    this.user,
    this.allUniversities = const [],
    this.allUniversitiesNames = const [],
    this.filteredUniversityData = const [],
    this.profilePicture,
    this.selectedUniversityID,
    this.selectedUniversityId,
    this.selectedUniversity,
    this.dob,
    this.selectedIndustry,
  });

  BusinessProfileState copyWith({
    bool? loading,
    UserModel? user,
    File? profilePicture,
    String? selectedUniversity,
    int? selectedUniversityId,
    List<dynamic>? allUniversities,
    List<String>? allUniversitiesNames,
    String? selectedIndustry,
    List<dynamic>? filteredUniversityData,
    DateTime? dob,
  }) {
    return BusinessProfileState(
      user: user ?? this.user,
      dob: dob ?? this.dob,
      loading: loading ?? this.loading,
      allUniversities: allUniversities ?? this.allUniversities,
      allUniversitiesNames: allUniversitiesNames ?? this.allUniversitiesNames,
      selectedUniversity: selectedUniversity ?? this.selectedUniversity,
      selectedUniversityId: selectedUniversityId ?? this.selectedUniversityId,
      filteredUniversityData:
          filteredUniversityData ?? this.filteredUniversityData,
      profilePicture: profilePicture ?? this.profilePicture,
      selectedIndustry: selectedIndustry ?? this.selectedIndustry,
    );
  }
}
