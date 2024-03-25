// ignore_for_file: public_member_api_docs, sort_constructors_first
class AthleteHomeState {
  final List<String> filterSports;
  final List<String> filterJobTypes;
  final String filterDuration;
  final String filterCompensation;

  const AthleteHomeState({
    this.filterSports = const [],
    this.filterJobTypes = const [],
    this.filterDuration = '',
    this.filterCompensation = '',
  });

  AthleteHomeState copyWith({
    List<String>? filterSports,
    List<String>? filterJobTypes,
    String? filterDuration,
    String? filterCompensation,
  }) {
    return AthleteHomeState(
      filterSports: filterSports ?? this.filterSports,
      filterJobTypes: filterJobTypes ?? this.filterJobTypes,
      filterDuration: filterDuration ?? this.filterDuration,
      filterCompensation: filterCompensation ?? this.filterCompensation,
    );
  }
}
