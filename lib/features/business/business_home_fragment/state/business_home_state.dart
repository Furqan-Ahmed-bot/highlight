// ignore_for_file: public_member_api_docs, sort_constructors_first
class BusinessHomeState {
  final String? filterCategory;
  final List<String> filterSports;
  final int? filterRating;
  final String? filterFollowers;
  final String? filterFollowersValue;
  final double? filterDistance;
  List<dynamic> allAthelete;
  List<dynamic> newAthelete;
  List<dynamic> popularAthelete;
  List<dynamic> regionalAthelete;
  List<dynamic> universityAthelete;
  List<dynamic> filteredAthletes;
  List<dynamic> AllFilteredAthletes;

  Map singleAthelete;
  String? sportTag;
  String? sportTagId;
  List<dynamic> sportTagIds;
  bool loading;

  BusinessHomeState({
    this.filterSports = const [],
    this.filterCategory,
    this.filterRating,
    this.filterFollowers,
    this.filterFollowersValue,
    this.filterDistance,
    this.allAthelete = const [],
    this.newAthelete = const [],
    this.popularAthelete = const [],
    this.regionalAthelete = const [],
    this.universityAthelete = const [],
    this.filteredAthletes = const [],
    this.AllFilteredAthletes = const [],
    this.singleAthelete = const {},
    this.loading = false,
    this.sportTag,
    this.sportTagId,
    this.sportTagIds = const [],
  });

  BusinessHomeState copyWith({
    String? filterCategory,
    List<String>? filterSports,
    int? filterRating,
    String? filterFollowers,
    final String? filterFollowersValue,
    double? filterDistance,
    List<dynamic>? allAthelete,
    List<dynamic>? newAthelete,
    List<dynamic>? popularAthelete,
    List<dynamic>? regionalAthelete,
    List<dynamic>? universityAthelete,
    List<dynamic>? filteredAthletes,
    List<dynamic>? AllFilteredAthletes,
    Map? singleAthelete,
    bool? loading,
    String? sportTag,
    String? sportTagId,
    List<dynamic>? sportTagIds,
  }) {
    return BusinessHomeState(
      sportTag: sportTag ?? this.sportTag,
      sportTagId: sportTagId ?? this.sportTagId,
      filterSports: filterSports ?? this.filterSports,
      filterCategory: filterCategory ?? this.filterCategory,
      filterRating: filterRating ?? this.filterRating,
      filterFollowers: filterFollowers ?? this.filterFollowers,
      filterFollowersValue: filterFollowersValue ?? this.filterFollowersValue,
      filterDistance: filterDistance ?? this.filterDistance,
      allAthelete: allAthelete ?? this.allAthelete,
      newAthelete: newAthelete ?? this.newAthelete,
      popularAthelete: popularAthelete ?? this.popularAthelete,
      regionalAthelete: regionalAthelete ?? this.regionalAthelete,
      universityAthelete: universityAthelete ?? this.universityAthelete,
      filteredAthletes: filteredAthletes ?? this.filteredAthletes,
      AllFilteredAthletes: AllFilteredAthletes ?? this.AllFilteredAthletes,
      singleAthelete: singleAthelete ?? this.singleAthelete,
      sportTagIds: sportTagIds ?? this.sportTagIds,
      loading: loading ?? this.loading,
    );
  }
}
