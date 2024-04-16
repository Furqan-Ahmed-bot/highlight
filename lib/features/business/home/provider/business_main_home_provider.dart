//StateNotifier Provider instance
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:highlight/features/business/business_home_fragment/view/business_home_fragment_view.dart';
import 'package:highlight/features/business/business_job_alert_fragment/view/job_alert_fragment_view.dart';
import 'package:highlight/features/business/business_schedule_fragment/view/business_schedule_fragment_view.dart';
import 'package:highlight/features/business/chat/view/business_chat_fragment_view.dart';
import 'package:highlight/model/home_fragment_model.dart';
import 'package:highlight/resources/app_assets.dart';
import 'package:highlight/resources/app_string.dart';
import 'package:highlight/resources/global.dart';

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
    G.Log(v);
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
      body: const BusinessHomeFragmentView()),
  HomeFragment(
    title: AppStrings.jobsAlerts,
    label: AppStrings.jobsAlerts,
    icon: AppAssets.svg.jobAlertInActive,
    activeIcon: AppAssets.svg.jobAlertActive,
    body: JobAlertFragmentView(),
  ),
  HomeFragment(
    title: '',
    label: AppStrings.createJob,
    icon: AppAssets.svg.createJob,
    activeIcon: AppAssets.svg.createJob,
    body: Container(),
  ),
  HomeFragment(
    title: AppStrings.chat,
    label: AppStrings.chats,
    icon: AppAssets.svg.chat,
    activeIcon: AppAssets.svg.chatActive,
    body: BusinessChatFragmentView(),
  ),
  HomeFragment(
    title: AppStrings.mySchedules,
    label: AppStrings.schedules,
    icon: AppAssets.svg.schedule,
    activeIcon: AppAssets.svg.scheduleActive,
    body: BusinessScheduleFragmentView(),
  ),
];
