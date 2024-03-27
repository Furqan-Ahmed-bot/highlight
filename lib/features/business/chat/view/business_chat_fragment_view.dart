import 'package:flutter/material.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessChatFragmentView extends StatelessWidget {
  BusinessChatFragmentView({super.key});

  final List<String> tabs = [
    'Messages',
    'Groups',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      initialIndex: 0,
      animationDuration: const Duration(milliseconds: 300),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(1.sw, 92.h),
          child: Padding(
            padding: 30.h.topPad(),
            child: CustomTabBar.detault(
              context,
              tabs,
            ),
          ),
        ),
        body: TabBarView(
          children: [
            buildMessagesUi(context),
            buildGroupsUi(context),
          ],
        ),
      ),
    );
  }

  Widget buildMessagesUi(BuildContext context) {
    return Stack(
      children: [
        ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: 0.055.sw,
          ),
          itemCount: 13,
          separatorBuilder: (_, i) => 20.h.verticalSpace,
          itemBuilder: (_, i) => InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.businessSingleChat,
            ),
            child: CustomCard.chatCard(
              context,
              title: 'Darlene Robertson',
            ),
          ),
        ),
        Positioned(
          right: 24.w,
          bottom: 10.h,
          child: addButton(
            context,
            () => Navigator.pushNamed(
              context,
              RouteName.businessStartNewChat,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildGroupsUi(BuildContext context) {
    return Stack(
      children: [
        ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: 0.055.sw,
          ),
          itemCount: 2,
          separatorBuilder: (_, i) => 20.h.verticalSpace,
          itemBuilder: (_, i) => InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.businessGroupChat,
            ),
            child: CustomCard.chatCard(
              context,
              title: 'Business ABC Job Group',
            ),
          ),
        ),
        Positioned(
          right: 24.w,
          bottom: 10.h,
          child: addButton(
            context,
            () => Navigator.pushNamed(
              context,
              RouteName.businessCreateGroupChat,
            ),
          ),
        ),
      ],
    );
  }

  Widget addButton(BuildContext context, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 44.h,
        width: 44.w,
        decoration: BoxDecoration(
          color: context.secondary,
          borderRadius: BorderRadius.circular(4.r),
          border: Border.all(
            color: context.onSecondary.withOpacity(
              0.2,
            ),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: context.secondary.withOpacity(0.2),
              offset: const Offset(0, 4),
              blurRadius: 20,
            ),
          ],
        ),
        child: Center(
          child: SvgPicture.asset(
            AppAssets.svg.addChat,
          ),
        ),
      ),
    );
  }
}
