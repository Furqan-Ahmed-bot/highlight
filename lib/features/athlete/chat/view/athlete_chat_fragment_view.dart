import 'package:flutter/material.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteChatFragmentView extends StatelessWidget {
  AthleteChatFragmentView({super.key});

  final List<String> tabs = [
    'Messages',
    'Groups',
  ];
  ValueNotifier<int> currentTabIndex = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: currentTabIndex,
      builder: (_, currentIndex, c) {
        return Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 30.h,
                horizontal: 0.055.sw,
              ),
              child: CustomTabBar.tabBar(
                context,
                options: tabs,
                currentIndex: currentIndex,
                onChanged: (i) => currentTabIndex.value = i,
              ),
            ),
            Expanded(
              child: currentIndex == 0
                  ? buildMessagesUi(context)
                  : buildGroupsUi(context),
            ),
          ],
        );
      },
    );
  }

  Widget buildMessagesUi(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: 0.055.sw,
      ),
      itemCount: 3,
      separatorBuilder: (_, i) => 20.h.verticalSpace,
      itemBuilder: (_, i) => InkWell(
          onTap: () => Navigator.pushNamed(
                context,
                RouteName.athleteSingleChat,
              ),
          child: CustomCard.chatCard(context)),
    );
  }

  Widget buildGroupsUi(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: 0.055.sw,
      ),
      itemCount: 2,
      separatorBuilder: (_, i) => 20.h.verticalSpace,
      itemBuilder: (_, i) => InkWell(
        onTap: () => Navigator.pushNamed(
          context,
          RouteName.athleteGroupChat,
        ),
        child: CustomCard.chatCard(
          context,
          title: 'Business ABC Job Group',
        ),
      ),
    );
  }
}
