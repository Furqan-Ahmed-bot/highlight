

// ignore_for_file: public_member_api_docs, sort_constructors_first
class AthleteSearchBusinessState {
 
  List<dynamic> allBusinesses;
  List<dynamic> favoriteBusinesses;
  List<dynamic> premiumBusinesses;
  List<dynamic> specificBusinessJobs;
  bool loading;

  AthleteSearchBusinessState({

    this.allBusinesses = const [],
    this.favoriteBusinesses = const [],
    this.premiumBusinesses = const [],
    this.specificBusinessJobs = const[],
   
    
    this.loading = false,
  
  });
  AthleteSearchBusinessState copyWith({


    List<dynamic>? allBusinesses,
    List<dynamic>? favoriteBusinesses,
    List<dynamic>? premiumBusinesses,
    List<dynamic>? specificBusinessJobs, 
    bool? loading,

  }) {
    return AthleteSearchBusinessState(
      allBusinesses: allBusinesses ?? this.allBusinesses,
      favoriteBusinesses: favoriteBusinesses ?? this.favoriteBusinesses,
      premiumBusinesses: premiumBusinesses ?? this.premiumBusinesses,
      specificBusinessJobs: specificBusinessJobs ?? this.specificBusinessJobs,
      loading: loading ?? this.loading,
    );
  }
}
