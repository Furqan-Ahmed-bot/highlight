// ignore_for_file: unused_local_variable, unnecessary_brace_in_string_interps, avoid_print, no_leading_underscores_for_local_identifiers

import 'package:highlight/features/business/business_home_fragment/state/business_home_state.dart';
import 'package:highlight/repository/business/all_athlete_repository.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';

class BusinessHomeProvider extends StateNotifier<BusinessHomeState> {
  final AllAthleteRepository repo;

  BusinessHomeProvider({
    required this.repo,
  }) : super(BusinessHomeState());

  void initSearchFilter() {
    state = BusinessHomeState(
      allAthelete: state.allAthelete,
      loading: state.loading,
      newAthelete: state.newAthelete,
      popularAthelete: state.popularAthelete,
      regionalAthelete: state.regionalAthelete,
      singleAthelete: state.singleAthelete,
    );

    sportIds = [];
  }

  validation(context) {
    if (state.filterCategory == null &&
        state.filterRating == null &&
        state.filterFollowersValue == null &&
        state.filterDistance == null &&
        sportIds.isEmpty &&
        UniversityIds.isEmpty) {
      Utils.warningBar(context: context, message: 'No Filter Applied');

      print('No Filter');
    } else {
      getFilteredAtheleteData();
      Navigator.pushNamed(context, RouteName.searchAthlete);
    }
  }

  void setSportFilter({String? sport}) {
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

  Future<dynamic> getAllAthletes() async {
    try {
      state = state.copyWith(loading: true);

      final results = await Future.wait([
        repo.getAllAthletes(isAllVisible: false),
        repo.getNewAthletes(isAllVisible: false),
        repo.getPopularAthletes(isAllVisible: false),
        repo.getRegionalAthletes(isAllVisible: false),
        repo.getUniversityAthletes(isAllVisible: false)
      ]);
      state = state.copyWith(
        allAthelete: results[0]['data'],
        newAthelete: results[1]['data'],
        popularAthelete: results[2]['data'],
        regionalAthelete: results[3]['data'],
        universityAthelete: results[4]['data'],
        loading: false,
      );
    } catch (e) {
      state = state.copyWith(loading: false);
      G.Log(e);
    }
  }

  Future<dynamic> getAllAthleteData(isVisible) async {
    state = state.copyWith(loading: true);
    await repo.getAllAthletes(isAllVisible: isVisible).then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        allAthelete: data,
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

  Future<dynamic> getNewAthleteData(isVisible) async {
    state = state.copyWith(loading: true);
    await repo.getNewAthletes(isAllVisible: isVisible).then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        allAthelete: data,
        AllFilteredAthletes: data,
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

  Future<dynamic> getPopularAthleteData(isVisible) async {
    state = state.copyWith(loading: true);
    await repo.getPopularAthletes(isAllVisible: isVisible).then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        allAthelete: data,
        AllFilteredAthletes: data,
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

  Future<dynamic> getUniversityAthleteData(isVisible) async {
    state = state.copyWith(loading: true);
    await repo.getUniversityAthletes(isAllVisible: isVisible).then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        allAthelete: data,
        AllFilteredAthletes: data,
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

  Future<dynamic> getRegionalAthleteData(isVisible) async {
    state = state.copyWith(loading: true);
    await repo.getRegionalAthletes(isAllVisible: isVisible).then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        allAthelete: data,
        AllFilteredAthletes: data,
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

  Future<dynamic> getSingleAthleteData(id) async {
    state = state.copyWith(loading: true);
    await repo.getSingleAthletes(id).then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        singleAthelete: data,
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

  Future<dynamic> getFilteredAtheleteData() async {
    state = state.copyWith(loading: true);
    var params = {
      'type': state.filterCategory,
      'rating': state.filterRating,
      'sportIds': sportIds.join(','),
      'universityIds': UniversityIds.join(','),
      'instagramFollowersGreaterThan': state.filterFollowersValue,
      'distance': state.filterDistance
    };
    await repo.getFilteredAthletes(params).then((res) {
      G.Log(res);

      final data = res["data"];

      state = state.copyWith(
        filteredAthletes: data,
        allAthelete: data,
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

  searchFilteredAthlete(query) {
    state.allAthelete = state.filteredAthletes;
    if (query.isEmpty) {
      state = state.copyWith(allAthelete: state.filteredAthletes);
    } else {
      state = state.copyWith(allAthelete: state.filteredAthletes.where((item) => (item['fullName'].toLowerCase()).contains(query)).toList());
    }
  }

  searchAllAthlete(query) {
    state.allAthelete = state.AllFilteredAthletes;
    if (query.isEmpty) {
      state = state.copyWith(allAthelete: state.AllFilteredAthletes);
    } else {
      state = state.copyWith(allAthelete: state.AllFilteredAthletes.where((item) => (item['fullName'].toLowerCase()).contains(query)).toList());
    }
  }

  Future<void> ReportJob(context, data) async {
    state = state.copyWith(loading: true);
    // final data = {
    //   "jobId": jobid,
    // };
    await repo.reportJob(data).then((res) {
      if (res['status']['success'] == true) {
        state = state.copyWith(loading: false);
        CustomDialog.successDialog(
          context,
          onTap: () {
            Navigator.popUntil(context, (route) => route.isFirst);
          },
          buttonText: AppStrings.goBack,
          subTitle: AppStrings.jobReportSenttoAdmin,
        );
      } else {
        state = state.copyWith(loading: false);
      }

      G.Log(res);
    }).onError((error, stackTrace) {
      Utils.warningBar(context: context, message: error.toString());

      state = state.copyWith(loading: false);
      G.Log(error);
    });
  }

  void setCategory(String category) => state = state.copyWith(filterCategory: category);

  // updateSportTag(String? sportTag, String? sportTagId, [List? sportTagIds]) {
  //   sportTagIds!.add(sportTagId);

  //   print('Sport Tag Ids ${sportTagIds}');
  //   state = state.copyWith(
  //     sportTag: sportTag,
  //     sportTagId: sportTagId,
  //   );
  // }
  List sportIds = [];
  void updateSportTag(String sportName, String sportId) {
    if (sportIds.contains(sportId)) {
      List<String> _filterSports = [...state.filterSports];
      _filterSports.remove(sportName);
      state = state.copyWith(filterSports: _filterSports);
      sportIds.remove(sportId);
    } else {
      state = state.copyWith(filterSports: [...state.filterSports, sportName]);

      sportIds.add(sportId);
    }
    print('ratings ${sportId}');
    print('list ${sportIds}');
  }

  void setRating(rating) => state = state.copyWith(filterRating: rating);
  void setFollowers(followers, followersvalue) => state = state.copyWith(filterFollowers: followers, filterFollowersValue: followersvalue);
  void setDistance(distance) => state = state.copyWith(filterDistance: distance);
}

final StateNotifierProvider<BusinessHomeProvider, BusinessHomeState> businessHomeProvider =
    StateNotifierProvider((ref) => BusinessHomeProvider(repo: AllAthleteRepository()));
