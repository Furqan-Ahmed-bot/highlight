// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:highlight/model/job_model.dart';

class JobState {
  final String reportReason;
  final List<JobModel> savedJobs;
  bool isloading;

   JobState({
    this.reportReason = '',
    this.savedJobs = const [],
    this.isloading = false,
  });

  JobState copyWith({
    String? reportReason,
    List<JobModel>? savedJobs,
    bool? isloading
  }) {
    return JobState(
      reportReason: reportReason ?? this.reportReason,
      savedJobs: savedJobs ?? this.savedJobs,
      isloading: isloading ?? this. isloading
    );
  }
}
