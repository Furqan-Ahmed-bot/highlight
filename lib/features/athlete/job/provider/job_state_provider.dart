// ignore_for_file: non_constant_identifier_names

import 'package:highlight/features/athlete/job/state/job_state.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../../repository/athlete/all_jobs_repository.dart';

class JobStateProvider extends StateNotifier<JobState> {
  final AllJobsRepository repo;
  JobStateProvider({required this.repo}) : super(JobState());

  void setReportRaeson(String? reason) {
    state = state.copyWith(reportReason: reason);
  }

  Future<void> ReportJob(context, data) async {
    state = state.copyWith(isloading: true);
    // final data = {
    //   "jobId": jobid,
    // };
    await repo.reportJob(data).then((res) {
      if (res['status']['success'] == true) {
        state = state.copyWith(isloading: false);
        CustomDialog.successDialog(
          context,
          onTap: () {
            Navigator.popUntil(context, (route) => route.isFirst);
          },
          buttonText: AppStrings.goBack,
          subTitle: AppStrings.jobReportSenttoAdmin,
        );
      } else {
        state = state.copyWith(isloading: false);
      }

      G.Log(res);
    }).onError((error, stackTrace) {
              Utils.warningBar(context: context, message: error.toString());

      state = state.copyWith(isloading: false);
      G.Log(error);
    });
  }
}

final AutoDisposeStateNotifierProvider<JobStateProvider, JobState>
    jobStateProvider =
    AutoDisposeStateNotifierProvider<JobStateProvider, JobState>(
        (ref) => JobStateProvider(repo: AllJobsRepository()));
