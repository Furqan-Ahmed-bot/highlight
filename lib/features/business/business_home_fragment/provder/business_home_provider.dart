import 'package:highlight/features/business/business_home_fragment/state/business_home_state.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessHomeProvider extends StateNotifier<BusinessHomeState> {
  BusinessHomeProvider() : super(const BusinessHomeState());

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

  void setCategory(String category) =>
      state = state.copyWith(filterCategory: category);

  void setRating(rating) => state = state.copyWith(filterRating: rating);
  void setFollowers(followers) =>
      state = state.copyWith(filterFollowers: followers);
  void setDistance(distance) =>
      state = state.copyWith(filterDistance: distance);
}

final AutoDisposeStateNotifierProvider<BusinessHomeProvider, BusinessHomeState>
    businessHomeProvider =
    AutoDisposeStateNotifierProvider((ref) => BusinessHomeProvider());
