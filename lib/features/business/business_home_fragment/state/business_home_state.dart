// ignore_for_file: public_member_api_docs, sort_constructors_first
class BusinessHomeState {
  final String? filterCategory;
  final List<String> filterSports;
  final int? filterRating;
  final String? filterFollowers;
  final double? filterDistance;

  const BusinessHomeState({
    this.filterSports = const [],
    this.filterCategory,
    this.filterRating,
    this.filterFollowers,
    this.filterDistance,
  });

  BusinessHomeState copyWith({
    String? filterCategory,
    List<String>? filterSports,
    int? filterRating,
    String? filterFollowers,
    double? filterDistance,
  }) {
    return BusinessHomeState(
      filterSports: filterSports ?? this.filterSports,
      filterCategory: filterCategory ?? this.filterCategory,
      filterRating: filterRating ?? this.filterRating,
      filterFollowers: filterFollowers ?? this.filterFollowers,
      filterDistance: filterDistance ?? this.filterDistance,
    );
  }
}
