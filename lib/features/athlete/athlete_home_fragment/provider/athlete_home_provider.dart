import 'package:highlight/features/athlete/athlete_home_fragment/services/athlete_home_sevices.dart';
import 'package:highlight/features/athlete/athlete_home_fragment/state/athlete_home_state.dart';
import 'package:highlight/model/job_model.dart';
import 'package:highlight/resources/basic_export.dart';

final athleteHomeServiceProvider = Provider<AthleteHomeServices>(
  (ref) => AthleteHomeServices(),
);

//Future Provider
FutureProvider? homeJobsProvider;

class AthleteHomeProvider extends StateNotifier<AthleteHomeState> {
  AthleteHomeProvider() : super(const AthleteHomeState());

  void setSportFilter({String? sport}) {
    final List<String> _sports = [...state.filterSports];
    if (sport != null) {
      if (_sports.contains(sport)) {
        _sports.remove(sport);
      } else {
        _sports.add(sport);
      }
      state = state.copyWith(filterSports: _sports);
    }
  }

  void setJobTypeFilter({String? jobType}) {
    final List<String> _jobType = [...state.filterJobTypes];
    if (jobType != null) {
      if (_jobType.contains(jobType)) {
        _jobType.remove(jobType);
      } else {
        _jobType.add(jobType);
      }
      state = state.copyWith(filterJobTypes: _jobType);
    }
  }

  void setDurationFilter({String? duration}) {
    if (duration != null && duration != state.filterDuration) {
      state = state.copyWith(filterDuration: duration);
    }
  }

  void setCompensationFilter({String? compensation}) {
    if (compensation != null && compensation != state.filterDuration) {
      state = state.copyWith(filterCompensation: compensation);
    }
  }
}

final AutoDisposeStateNotifierProvider<AthleteHomeProvider, AthleteHomeState>
    athleteHomeProviderNotifier =
    AutoDisposeStateNotifierProvider<AthleteHomeProvider, AthleteHomeState>(
        (ref) => AthleteHomeProvider());
