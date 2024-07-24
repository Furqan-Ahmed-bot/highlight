import 'package:highlight/features/business/business_create_job_fragment/state/get_allsports_state.dart';
import 'package:highlight/repository/business/business_job_repository.dart';
import 'package:highlight/resources/basic_export.dart';

class GetAllSportsProvider extends StateNotifier<SportsState> {
  final BuisnessJobRepository repo;
  GetAllSportsProvider({
    required this.repo,
  }) : super(SportsState());

  updateSportTag(sports) {
    for (var i = 0; i < state.allSport.length; i++) {
      if (sports == state.allSport[i]['name']) {
        print(state.allSport[i]['id']);
      }
    }
  }

  Future<dynamic> getAllsports() async {
    state = state.copyWith(loading: true);
    await repo.getAllSports().then((res) {
      G.Log(res);

      final data = res["data"];

      state.allSport = data;

      if (state.allSport.isNotEmpty) {
        state = state.copyWith(loading: false);
      }

      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }
}

final StateNotifierProvider<GetAllSportsProvider, SportsState>
    getAllSportsProvider =
    StateNotifierProvider<GetAllSportsProvider, SportsState>(
        (ref) => GetAllSportsProvider(
              repo: BuisnessJobRepository(),
            ));
