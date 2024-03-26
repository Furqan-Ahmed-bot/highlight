//StateNotifier Provider instance
import 'package:highlight/features/business/business_home_fragment/view/business_home_fragment_view.dart';
import 'package:highlight/model/home_fragment_model.dart';
import 'package:highlight/resources/basic_export.dart';

final businessMainHomeProvider =
    StateNotifierProvider.autoDispose<BusinessMainHomeProvider, int>(
  (ref) {
    return BusinessMainHomeProvider();
  },
);

final popInvokeTime = StateProvider.autoDispose<DateTime?>((ref) => null);

class BusinessMainHomeProvider extends StateNotifier<int> {
  BusinessMainHomeProvider() : super(0);

  void setIndex(int v) {
    if (v != state) {
      state = v;
    }
  }
}

final List<HomeFragment> businesshomeFragments = [
  HomeFragment(
    title: AppStrings.home,
    label: AppStrings.home,
    icon: AppAssets.svg.home,
    activeIcon: AppAssets.svg.homeActive,
    body: BusinessHomeFragmentView()
  ),
  HomeFragment(
    title: AppStrings.mySchedules,
    label: AppStrings.schedules,
    icon: AppAssets.svg.schedule,
    activeIcon: AppAssets.svg.scheduleActive,
    body: Container(
      color: Colors.blue,
    ),
  ),
  HomeFragment(
    title: AppStrings.chat,
    label: AppStrings.chats,
    icon: AppAssets.svg.chat,
    activeIcon: AppAssets.svg.chatActive,
    body: Container(
      color: Colors.pink,
    ),
  ),
  HomeFragment(
    title: AppStrings.savedJobs,
    label: AppStrings.saved,
    icon: AppAssets.images.saved,
    activeIcon: AppAssets.svg.savedActive,
    body: Container(
      color: Colors.orange,
    ),
  ),
  HomeFragment(
    title: AppStrings.myProfile,
    label: AppStrings.profile,
    icon: AppAssets.svg.profileGrey,
    activeIcon: AppAssets.svg.profileActive,
    body: Container(
      color: Colors.green,
    ),
  ),
];
