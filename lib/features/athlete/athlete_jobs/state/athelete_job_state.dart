

// ignore_for_file: public_member_api_docs, sort_constructors_first
class AtheleteJobState {
  List<dynamic> appliedJobs;
  List<dynamic> ongogingJobs;
  List<dynamic> closedJobs;
  bool loading;

  AtheleteJobState({
    this.appliedJobs = const [],
    this.ongogingJobs = const [],
    this.closedJobs = const [],
    this.loading = false,

  });

  AtheleteJobState copyWith({

    List<dynamic>? appliedJobs,
    List<dynamic>? ongogingJobs,
    List<dynamic>? closedJobs,
    bool? loading,

  }) {
    return AtheleteJobState(
      appliedJobs: appliedJobs ?? this.appliedJobs,
      ongogingJobs: ongogingJobs ?? this.ongogingJobs,
      closedJobs: closedJobs ?? this.closedJobs,
      loading: loading ?? this.loading,
    );
  }
}
