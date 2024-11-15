import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class CreateJobState {
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController qualificationController;
  final TextEditingController salaryController;

  bool isUniversityAthlete;
  bool forSingleUniversity;
  String? sportTag;
  String? sportTagId;
  String? jobTypeTag;
  String? jobTypeTagValue;
  File? image;
  List jobsData;
  bool isLoading;
  CreateJobState({
    required this.titleController,
    required this.descriptionController,
    required this.qualificationController,
    required this.salaryController,
    this.isUniversityAthlete = false,
    this.forSingleUniversity = false,
    this.sportTag,
    this.sportTagId,
    this.jobTypeTag,
    this.jobTypeTagValue,
    this.jobsData = const [],
    this.isLoading = false,
    this.image,
  });

  CreateJobState copyWith({
    String? sportTag,
    String? sportTagId,
    String? jobTypeTag,
    String? jobTypeTagValue,
    bool? isUniversityAthlete,
    bool? forSingleUniversity,
    File? image,
    List? jobsData,
    bool? isLoading,
  }) {
    return CreateJobState(
        titleController: titleController,
        descriptionController: descriptionController,
        qualificationController: qualificationController,
        salaryController: salaryController,
        sportTag: sportTag ?? this.sportTag,
        sportTagId: sportTagId ?? this.sportTagId,
        jobTypeTag: jobTypeTag ?? this.jobTypeTag,
        jobTypeTagValue: jobTypeTagValue ?? this.jobTypeTagValue,
        isUniversityAthlete: isUniversityAthlete ?? this.isUniversityAthlete,
        forSingleUniversity: forSingleUniversity ?? this.forSingleUniversity,
        image: image ?? this.image,
        jobsData: jobsData ?? this.jobsData,
        isLoading: isLoading ?? this.isLoading);
  }
}
