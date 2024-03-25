import 'package:highlight/features/athlete/job/state/job_state.dart';
import 'package:highlight/resources/basic_export.dart';

class JobStateProvider extends StateNotifier<JobState> {
  JobStateProvider() : super(const JobState());

  void setReportReason(String? reason) {
    state = state.copyWith(reportReason: reason);
  }
}

final AutoDisposeStateNotifierProvider<JobStateProvider, JobState>
    jobStateProvider =
    AutoDisposeStateNotifierProvider<JobStateProvider, JobState>(
        (ref) => JobStateProvider());
