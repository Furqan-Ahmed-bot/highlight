// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:highlight/model/job_model.dart';

class JobState {
  final String reportReason;
  final List<JobModel> savedJobs;

  const JobState({
    this.reportReason = '',
    this.savedJobs = const [],
  });

  JobState copyWith({
    String? reportReason,
    List<JobModel>? savedJobs,
  }) {
    return JobState(
      reportReason: reportReason ?? this.reportReason,
      savedJobs: savedJobs ?? this.savedJobs,
    );
  }
}
