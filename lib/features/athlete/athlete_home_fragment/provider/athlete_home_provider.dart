// ignore_for_file: non_constant_identifier_names, no_leading_underscores_for_local_identifiers, unused_local_variable, unnecessary_brace_in_string_interps, avoid_print

import 'package:highlight/features/athlete/athlete_home_fragment/services/athlete_home_sevices.dart';
import 'package:highlight/features/athlete/athlete_home_fragment/state/athlete_home_state.dart';
import 'package:highlight/repository/athlete/all_jobs_repository.dart';
import 'package:highlight/resources/basic_export.dart';
import '../../../../repository/business/all_athlete_repository.dart';
import '../../athlete_business_profile/view/athlete_search_business_view.dart';
import '../view/search_job_view.dart';

final athleteHomeServiceProvider = Provider<AthleteHomeServices>(
  (ref) => AthleteHomeServices(),
);

//Future Provider
FutureProvider? homeJobsProvider;

class AthleteHomeProvider extends StateNotifier<AthleteHomeState> {
  final AllJobsRepository repo;

  AthleteHomeProvider({required this.repo}) : super(AthleteHomeState());
  

    void initSearchFilter() {
    state = AthleteHomeState(
       filterSports:[],
       filterJobType: '',
       filterDuration: '',
       filterCompensation: ''
    );
  }

  void setSportFilter({String? sport}) {
    List data = [
      {'createdAt': 'createdtime', "image": 'imagePath'},
      {'createdAt': 'createdtime', "image": 'imagePath'},
    ];

    final List<String> _sports = [...state.filterSports];
    if (sport != null) {
      if (_sports.contains(sport)) {
        _sports.remove(sport);
      } else {
        _sports.add(sport);
      }
      state = state.copyWith(filterSports: _sports);
    }
  }

  void setJobTypeFilter({String? jobType}) {
    if (jobType != null) {
      state = state.copyWith(filterJobType: jobType);
    }
    // final List<String> _jobType = [...state.filterJobTypes];
    // if (jobType != null) {
    //   if (_jobType.contains(jobType)) {
    //     _jobType.remove(jobType);
    //   } else {
    //     _jobType.add(jobType);
    //   }
    //   state = state.copyWith(filterJobTypes: _jobType);
    // }
  }

  void setDurationFilter({String? duration, String? value}) {
    if (duration != null && duration != state.filterDuration) {
      state = state.copyWith(filterDuration: duration);
      state = state.copyWith(filterDurationValue: value);
    }
  }

  void setCompensationFilter({String? compensation}) {
    if (compensation != null && compensation != state.filterDuration) {
      state = state.copyWith(filterCompensation: compensation);
    }
  }

  getAllJobs() async {
    state = state.copyWith(loading: true);
    await repo.getAllJobs().then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        allJobs: data,
        loading: false,
      );

      for (var i = 0; i < data.length; i++) {
        if (data[i]['UserSavedJobs'].isNotEmpty) {
          addToSaveList(data[i]['id'], 'yess');
        }
      }
      print('saved job list  ${state.savedJobsForUi}');
      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  getSingleJob(id) async {
    state = state.copyWith(loading: true);
    await repo.getSingleJobs(id).then((res) {
      G.Log(res);

      final data = res["data"]['job'];

      state = state.copyWith(
        singleJob: data,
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

  Future<void> saveJob(context, jobid) async {
    final data = {
      "jobId": jobid,
    };
    await repo.saveJob(data).then((res) {
      G.Log(res);
    }).onError((error, stackTrace) {
      G.Log(error);

      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<void> ApplyForJob(context, jobid) async {
    state = state.copyWith(loading: true);

    final data = {
      "jobId": jobid,
    };
    await repo.applyjob(data).then((res) {
      G.Log(res);
      state = state.copyWith(loading: false);
      CustomDialog.successDialog(
        context,
        onTap: () {
          getAllJobs();
          Navigator.popUntil(context, (route) => route.isFirst);
        },
        buttonText: AppStrings.goBack,
        subTitle: AppStrings.jobApplicationSubmitted,
      );
    }).onError((error, stackTrace) {
      G.Log(error);
      state = state.copyWith(loading: false);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }

  getSavedJobs() async {
    state = state.copyWith(loading: true);
    await repo.getSavedJobs().then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        savedJobs: data,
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

    Future<void> MarkAsComplete(context, jobid) async {
    // final data = {
    //   "jobId": jobid,
    // };
    await repo.markascomplete(jobid).then((res) {
      G.Log(res);
      CustomDialog.successDialog(
                      context,
                      buttonText: AppStrings.goBack,
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },
                    );
    }).onError((error, stackTrace) {
      G.Log(error);

      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }


  validation(context) {
    if (state.filterJobType.isEmpty &&
        state.filterDuration.isEmpty &&
        state.filterCompensation.isEmpty) {
      Utils.warningBar(context: context, message: 'No Filter Applied');

      print('No Filter');
    } else {
      getFilteredJobsData();
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => SearchJobView()));
    }
  }

  Future<dynamic> getFilteredJobsData() async {
    state = state.copyWith(loading: true);
    var params = {
      'jobType': state.filterJobType,
      'datePosted': state.filterDurationValue,
      'minimumCompensation': state.filterCompensation,
    };

    print('data ${params}');
    await repo.getFilteredJobs(params).then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        filteredJobs : data,
        AllfilteredJobs: data,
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



    searchFilteredJobs(query) {
    state.filteredJobs = state.AllfilteredJobs;
    if (query.isEmpty) {
      state = state.copyWith(filteredJobs: state.AllfilteredJobs);
     
    } else {
      state = state.copyWith(filteredJobs: state.AllfilteredJobs.where((item) => (item['description'].toLowerCase()).contains(query)).toList());
    
    }
  }


  addToSaveList(id, saved) {
    if (saved == 'yess') {
      List updatedBanks = List.from(state.savedJobsForUi)..add(id);
      state = state.copyWith(savedJobsForUi: updatedBanks);
    } else {
      if (state.savedJobsForUi.contains(id)) {
        List updatedBanks = List.from(state.savedJobsForUi)..remove(id);
        state = state.copyWith(savedJobsForUi: updatedBanks);
      } else {
        List updatedBanks = List.from(state.savedJobsForUi)..add(id);
        state = state.copyWith(savedJobsForUi: updatedBanks);
      }
    }
  }

  Future<void> HideJob(context, jobid) async {
    final data = {
      "jobId": jobid,
    };
    await repo.hideJob(data).then((res) {
      if (res['status']['success'] == true) {
        removeJobById(jobid);
        Navigator.pop(context);
        Utils.successBar(context: context, message: 'Job Hide Successfully');
      }

      G.Log(res);
    }).onError((error, stackTrace) {
      G.Log(error);
    });
  }


    Future<void> UploadTaxData(context, data) async {
    state = state.copyWith(loading: true);


    await repo.uploadTaxData(data).then((res) {
      G.Log(res);
      state = state.copyWith(loading: false);
           CustomDialog.successDialog(
              context,
              buttonText: AppStrings.goBack,
              subTitle: AppStrings.taxInfoSubmittedSubtitle,
              onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
            );
    }).onError((error, stackTrace) {
      G.Log(error);
      state = state.copyWith(loading: false);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }
 
  
  //    getTaxData() async {
  //   state = state.copyWith(loading: true);
  //   await repo.getTaxData().then((res) {
  //     G.Log(res);

  //     final data = res["data"];

  //     state = state.copyWith(
  //       taxData: data['userTaxVerification'],
  //       loading: false, 
  //     );
  //     G.Log(data);
  //     return data;
  //   }).onError((error, stackTrace) {
  //     state = state.copyWith(loading: false);
  //     G.Log(error);
  //     throw error ?? Exception(AppStrings.somethingWentWrong);
  //   });
  // }

    Future<dynamic> getTaxData() async => await repo.getTaxData().then((res) {
        G.Log(res);
        // Navigator.pop(context);
        final data = res["data"] as Map<String, dynamic>;
        G.Log(data);
        return data;
      }).onError((error, stackTrace) {
        G.Log(error);
        throw error ?? Exception(AppStrings.somethingWentWrong);
      });

void removeJobById( id) {
  print('ID to remove: $id');
  print('Jobs before removal: ${state.allJobs.map((job) => job['id']).toList()}');

  final updatedJobs = state.allJobs.where((job) => job['id'] != id).toList();

  state = state.copyWith(allJobs: updatedJobs);

  print('Jobs after removal: ${state.allJobs.map((job) => job['id']).toList()}');
}
}

final AutoDisposeStateNotifierProvider<AthleteHomeProvider, AthleteHomeState>
    athleteHomeProviderNotifier =
    AutoDisposeStateNotifierProvider<AthleteHomeProvider, AthleteHomeState>(
        (ref) => AthleteHomeProvider(repo: AllJobsRepository()));

        
final AutoDisposeFutureProvider<dynamic> taxFutureProvider =
    AutoDisposeFutureProvider<dynamic>(
        (ref) => ref.read(athleteHomeProviderNotifier.notifier).getTaxData());
