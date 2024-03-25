//StateNotifier Provider instance
import 'package:highlight/features/athlete/athlete_home_fragment/view/athlete_home_fragment_view.dart';
import 'package:highlight/features/athlete/athlete_profile/view/athlete_my_profile_fragment_view.dart';
import 'package:highlight/features/athlete/athlete_saved_jobs/view/saved_job_fragment_view.dart';
import 'package:highlight/features/athlete/athlete_schedules/view/athlete_schedules_fragment_view.dart';
import 'package:highlight/features/athlete/chat/view/chat_fragment_view.dart';
import 'package:highlight/model/home_fragment_model.dart';
import 'package:highlight/resources/basic_export.dart';

final mainHomeProvider =
    StateNotifierProvider.autoDispose<MainHomeProvider, int>(
  (ref) {
    return MainHomeProvider();
  },
);

final popInvokeTime = StateProvider.autoDispose<DateTime?>((ref) => null);

class MainHomeProvider extends StateNotifier<int> {
  MainHomeProvider() : super(0);

  void setIndex(int v) {
    if (v != state) {
      state = v;
    }
  }
}

final List<HomeFragment> athletehomeFragments = [
  HomeFragment(
    title: AppStrings.home,
    label: AppStrings.home,
    icon: AppAssets.svg.home,
    activeIcon: AppAssets.svg.homeActive,
    body: const AthleteHomeFragmentView(),
  ),
  HomeFragment(
    title: AppStrings.mySchedules,
    label: AppStrings.schedules,
    icon: AppAssets.svg.schedule,
    activeIcon: AppAssets.svg.scheduleActive,
    body: const AthleteSchedulesFragmentView(),
  ),
  HomeFragment(
    title: AppStrings.chat,
    label: AppStrings.chats,
    icon: AppAssets.svg.chat,
    activeIcon: AppAssets.svg.chatActive,
    body: ChatFragmentView(),
  ),
  HomeFragment(
    title: AppStrings.savedJobs,
    label: AppStrings.saved,
    icon: AppAssets.images.saved,
    activeIcon: AppAssets.svg.savedActive,
    body: const AthleteSavedJobFragmentView(),
  ),
  HomeFragment(
    title: AppStrings.myProfile,
    label: AppStrings.profile,
    icon: AppAssets.svg.profileGrey,
    activeIcon: AppAssets.svg.profileActive,
    body: const AthleteMyProfileView(),
  ),
];
final List<HomeFragment> businesshomeFragments = [
  HomeFragment(
    title: AppStrings.home,
    label: AppStrings.home,
    icon: AppAssets.svg.home,
    activeIcon: AppAssets.svg.homeActive,
    body: Container(),
  ),
  HomeFragment(
    title: AppStrings.schedules,
    label: AppStrings.schedules,
    icon: AppAssets.svg.schedule,
    activeIcon: AppAssets.svg.scheduleActive,
    body: Container(),
  ),
  HomeFragment(
    title: AppStrings.chats,
    label: AppStrings.chats,
    icon: AppAssets.svg.chat,
    activeIcon: AppAssets.svg.chatActive,
    body: Container(),
  ),
  HomeFragment(
    title: AppStrings.profile,
    label: AppStrings.profile,
    icon: AppAssets.svg.profileGrey,
    activeIcon: AppAssets.svg.profileActive,
    body: Container(),
  ),
];
