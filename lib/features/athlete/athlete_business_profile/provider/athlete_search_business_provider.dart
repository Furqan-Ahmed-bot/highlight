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

         final combinedBusinesses = [
      ...results[0]['data'],
      ...results[1]['data'],
      ...results[2]['data'],
    ];

  state = state.copyWith(
      combinedBusiness: combinedBusinesses
    );
        for (var i = 0; i < combinedBusinesses.length; i++) {
        if (combinedBusinesses[i]['FavoriteBusinesses'].isNotEmpty) {
          addToFavorite(combinedBusinesses[i]['FavoriteBusinesses'][0]['id'], 'yess');
        }
      }

     print("combinedBusinesses  ${combinedBusinesses}"); 
  
    } catch (e) {
      state = state.copyWith(loading: false);
      G.Log(e);
    }
  }

   searchFilteredJobs(query) {
    if(query.isEmpty){
       state = state.copyWith(combineFilteredBusiness: []);
    }
    else{ 
             state = state.copyWith(combineFilteredBusiness: state.combinedBusiness.where((item) => (item['fullName'].toLowerCase()).contains(query)).toList());

             if(state.combineFilteredBusiness.isEmpty){
                state = state.copyWith(combineFilteredBusiness: ['*']);
             }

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

    addToFavorite(id, isFavorite) {
    if (isFavorite == 'yess') {
      List updatedList = List.from(state.addedToFavorite)..add(id);
      state = state.copyWith(addedToFavorite: updatedList);
    } else {
      if (state.addedToFavorite.contains(id)) {
        List updatedBanks = List.from(state.addedToFavorite)..remove(id);
        state = state.copyWith(addedToFavorite: updatedBanks);
      } else {
        List updatedBanks = List.from(state.addedToFavorite)..add(id);
        state = state.copyWith(addedToFavorite: updatedBanks);
      }
    }
  }
  
}

final StateNotifierProvider<AthleteSearchBusinessProvider, AthleteSearchBusinessState>
    athleteSearchBusinessProvider = StateNotifierProvider(
        (ref) => AthleteSearchBusinessProvider(repo: AthleteSearchBusinessRepository()));
