// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
class AthleteHomeState {
  final List<String> filterSports;
  final String filterJobType;
  final String filterDuration;
  final String filterDurationValue;
  final String filterCompensation;
  bool loading;
  List<dynamic> allJobs;
  List<dynamic> savedJobs;
  Map singleJob;
  List<dynamic> filteredJobs;
  List<dynamic> AllfilteredJobs;
  List<dynamic> savedJobsForUi;
  List<dynamic> filterJobTypes;
  Map taxData;

  AthleteHomeState({
    this.filterSports = const [],
    this.filterJobType = '',
    this.filterDuration = '',
    this.filterDurationValue = '',
    this.filterCompensation = '',
    this.loading = false,
    this.allJobs = const [],
    this.singleJob = const {},
    this.savedJobs = const [],
    this.filteredJobs = const [],
    this.AllfilteredJobs = const [],
    this.savedJobsForUi = const [],
    this.filterJobTypes = const [],
    this.taxData = const {},
  });

  AthleteHomeState copyWith(
      {List<String>? filterSports,
      String? filterJobType,
      String? filterDuration,
      String? filterDurationValue,
      String? filterCompensation,
      bool? loading,
      List<dynamic>? allJobs,
      Map? singleJob,
      List<dynamic>? savedJobs,
      List<dynamic>? filteredJobs,
      List<dynamic>? AllfilteredJobs,
      List<dynamic>? savedJobsForUi,
      List<dynamic>? filterJobTypes,
      Map? taxData}) {
    return AthleteHomeState(
        filterSports: filterSports ?? this.filterSports,
        filterJobType: filterJobType ?? this.filterJobType,
        filterDuration: filterDuration ?? this.filterDuration,
        filterDurationValue: filterDurationValue ?? this.filterDurationValue,
        filterCompensation: filterCompensation ?? this.filterCompensation,
        loading: loading ?? this.loading,
        allJobs: allJobs ?? this.allJobs,
        singleJob: singleJob ?? this.singleJob,
        savedJobs: savedJobs ?? this.savedJobs,
        filteredJobs: filteredJobs ?? this.filteredJobs,
        AllfilteredJobs: AllfilteredJobs ?? this.AllfilteredJobs,
        savedJobsForUi: savedJobsForUi ?? this.savedJobsForUi,
        filterJobTypes: filterJobTypes ?? this.filterJobTypes,
        taxData: taxData ?? this.taxData);
  }
}
