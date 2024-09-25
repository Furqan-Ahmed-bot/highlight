import 'package:highlight/resources/basic_export.dart';
import 'dart:convert';
import 'dart:io';
import 'package:highlight/features/business/business_create_job_fragment/state/business_job_state.dart';
import 'package:highlight/features/business/business_create_job_fragment/state/create_job_state.dart';
import 'package:highlight/repository/business/business_job_repository.dart';
import '../state/job_alert_state.dart';

final jobAlerProvider = StateProvider<int>((ref) => 0);

// ignore_for_file: equal_keys_in_map, unnecessary_brace_in_string_interps, non_constant_identifier_names

class JobAlertProvider extends StateNotifier<JobAlertState> {
  final BuisnessJobRepository repo;
  JobAlertProvider({
    required this.repo,
  }) : super(JobAlertState());

  Future<dynamic> getJobsAlert(params) async {
    state = state.copyWith(loading: true);
    await repo.getAllJobAlerts(params).then((res) {
      G.Log(res);
      final data = res["data"];

      state = state.copyWith(
        allJobAlerts: data,
        loading: false,
      );

      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);

      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<dynamic> getSpecificJobsAlert(params, jobid) async {
    state = state.copyWith(loading: true);
    await repo.getSpecificJobAlerts(params, jobid).then((res) {
      G.Log(res);
      final data = res["data"];

      state = state.copyWith(
        specificJobAlerts: data,
        loading: false,
      );

      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);

      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<void> changeApplicationStatus(data, id) async {
     state = state.copyWith(loading: true);
    await repo.changeJobApplicationStatus(data, id).then((res) {
      G.Log(res);

      if (data['status'] == 'REJECTED') {
        removeJobById(id);
      }

       state = state.copyWith(loading: false);
      // Navigator.pop(context);
      // Navigator.pop(context);
      return res;
    }).onError((error, stackTrace) {
       state = state.copyWith(loading: false);
      G.Log(error);
      
    });
  }

  Future<void> giveRating(data , athleteid , context) async {
     state = state.copyWith(loading: true);
    await repo.giveRating(data , athleteid).then((res) {
      G.Log(res);

        
       state = state.copyWith(loading: false);
       Navigator.pop(context);
       Navigator.pop(context);
       Navigator.pop(context);
     Utils.successBar(context: context, message: 'Reviewd Successfully');
      return res;
    }).onError((error, stackTrace) {
       state = state.copyWith(loading: false);
      G.Log(error);
      
    });
  }

  void removeJobById(id) {
    final updatedJobs =
        state.allJobAlerts.where((job) => job['id'] != id).toList();
    state = state.copyWith(allJobAlerts: updatedJobs);
    print(
        'Jobs after removal: ${state.allJobAlerts.map((job) => job['id']).toList()}');
  }
}

final StateNotifierProvider<JobAlertProvider, JobAlertState>
    businessJobProviderr =
    StateNotifierProvider<JobAlertProvider, JobAlertState>(
        (ref) => JobAlertProvider(
              repo: BuisnessJobRepository(),
            ));

final AutoDisposeFutureProvider<dynamic> jobsAlertFutureProvider =
    AutoDisposeFutureProvider<dynamic>(
        (ref) => ref.read(businessJobProviderr.notifier).getJobsAlert(''));
