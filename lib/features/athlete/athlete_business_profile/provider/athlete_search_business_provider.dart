// ignore_for_file: unused_local_variable, unnecessary_brace_in_string_interps, avoid_print, no_leading_underscores_for_local_identifiers

import 'package:highlight/features/business/business_home_fragment/state/business_home_state.dart';
import 'package:highlight/repository/business/all_athlete_repository.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../../repository/athlete/athlete_search_business_repository.dart';
import '../state/athlete_search_business_state.dart';

class AthleteSearchBusinessProvider extends StateNotifier<AthleteSearchBusinessState> {
  final AthleteSearchBusinessRepository repo;

  AthleteSearchBusinessProvider({
    required this.repo,
  }) : super(AthleteSearchBusinessState());

  // void initSearchFilter() {
  //   state = BusinessHomeState(
  //     allAthelete: state.allAthelete,
  //     loading: state.loading,
  //     newAthelete: state.newAthelete,
  //     popularAthelete: state.popularAthelete,
  //     regionalAthelete: state.regionalAthelete,
  //     singleAthelete: state.singleAthelete,
  //   );

 
  // }

  Future<dynamic> getAllBusinesses() async {
    try {
      state = state.copyWith(loading: true);

      final results = await Future.wait([
        repo.getAllBusinesses(),
        repo.getFavoriteBusinesses(),
        repo.getPremiumBusinesses(),
        
      ]);
      state = state.copyWith(
        allBusinesses: results[0]['data'],
        favoriteBusinesses: results[1]['data'],
        premiumBusinesses: results[2]['data'],
         loading: false,
      );
  
    } catch (e) {
      state = state.copyWith(loading: false);
      G.Log(e);
    }
  }

  
  
  Future<dynamic> getSpecificBusinessJobs(id) async {
    try {
      state = state.copyWith(loading: true);

      final results = await 
        repo.getSpecificBussinesJob(id).then((res) {
               state = state.copyWith(
        specificBusinessJobs: res['data'],  
         loading: false,
      );
           
        });  
    } catch (e) {
      state = state.copyWith(loading: false);
      G.Log(e);
    }
  }

   Future<dynamic> getFavoriteBusiness() async {
    try {
      state = state.copyWith(loading: true);

      final results = await 
        repo.getFavoriteBusinesses().then((res) {
               state = state.copyWith(
        favoriteBusinesses: res['data'],  
         loading: false,
      );
           
        });  
    } catch (e) {
      state = state.copyWith(loading: false);
      G.Log(e);
    }
  }

    Future<void> addBussinessToFavorite(context , businessId) async {
   
    final data = {
      "businessId": businessId,
    };
    await repo
        .favoriteBussiness(data)
        .then((res) {
      G.Log(res);
     
    }).onError((error, stackTrace) {
      G.Log(error);

      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }
  
}

final StateNotifierProvider<AthleteSearchBusinessProvider, AthleteSearchBusinessState>
    athleteSearchBusinessProvider = StateNotifierProvider(
        (ref) => AthleteSearchBusinessProvider(repo: AthleteSearchBusinessRepository()));
