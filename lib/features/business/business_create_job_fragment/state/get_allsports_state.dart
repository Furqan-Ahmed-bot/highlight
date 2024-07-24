// ignore_for_file: unnecessary_this

class SportsState {
  List<dynamic> allSport;
  bool loading;

  SportsState({
    this.allSport = const [],
    this.loading = false,
  });

  SportsState copyWith({
    List<dynamic>? allSport,
    bool? loading,
  }) {
    return SportsState(
      allSport: allSport ?? this.allSport,
      loading: loading ?? this.loading,
    );
  }
}
