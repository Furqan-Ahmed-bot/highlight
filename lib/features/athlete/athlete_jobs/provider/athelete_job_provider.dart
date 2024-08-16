// ignore_for_file: unused_local_variable, unnecessary_brace_in_string_interps, avoid_print, no_leading_underscores_for_local_identifiers

import 'package:highlight/features/athlete/athlete_jobs/state/athelete_job_state.dart';
import 'package:highlight/features/business/business_home_fragment/state/business_home_state.dart';
import 'package:highlight/repository/business/all_athlete_repository.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../../repository/athlete/all_jobs_repository.dart';

class AtheleteJobProvider extends StateNotifier<AtheleteJobState> {
  final AllJobsRepository repo;

  AtheleteJobProvider({
    required this.repo,
  }) : super(AtheleteJobState());

    Future<dynamic> getAppliedJobs() async {
    state = state.copyWith(loading: true);
    await repo.getAppliedJobs().then((res) {
      G.Log(res);
      final data = res["data"];
      state = state.copyWith(
        appliedJobs: data,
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


  Future<dynamic> getOngoingJobs() async {
    state = state.copyWith(loading: true);
    await repo.getongoingJobs().then((res) {
      G.Log(res);
      final data = res["data"];
      state = state.copyWith(
        appliedJobs: data,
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

  Future<dynamic> getCanceledJobs() async {
    state = state.copyWith(loading: true);
    await repo.getclosedJobs().then((res) {
      G.Log(res);
      final data = res["data"];
      state = state.copyWith(
        appliedJobs: data,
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

 
}

final StateNotifierProvider<AtheleteJobProvider, AtheleteJobState>
    atheleteJobProvider = StateNotifierProvider(
        (ref) => AtheleteJobProvider(repo: AllJobsRepository()));
