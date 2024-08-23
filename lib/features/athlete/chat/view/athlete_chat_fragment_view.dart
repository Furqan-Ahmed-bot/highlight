// ignore_for_file: must_be_immutable, prefer_const_constructors_in_immutables

import 'package:highlight/features/athlete/chat/state/chat_state.dart';
import 'package:highlight/resources/basic_export.dart';
import '../provider/chat_provider.dart';

class AthleteChatFragmentView extends ConsumerStatefulWidget {
  AthleteChatFragmentView({super.key});

  @override
  ConsumerState<AthleteChatFragmentView> createState() => _AthleteChatFragmentViewState();
}

class _AthleteChatFragmentViewState extends ConsumerState<AthleteChatFragmentView> {
  final List<String> tabs = [
    'Messages',
    'Groups',
  ];
  ValueNotifier<int> currentTabIndex = ValueNotifier(0);


   @override
  void initState() {
    Future.microtask((){
       ref.read(chatsProvider.notifier).getAllChats();
       ref.read(chatsProvider.notifier).getAllGroups();
       
    });
     
      
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatsProvider);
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
              child:
                  chatState.loading?
                  Utils.spinkit:

               currentIndex == 0
     
                  ? buildMessagesUi(context , chatState.allChats)
                  : buildGroupsUi(context , chatState.allGroups),
            ),
          ],
        );
      },
    );
  }

  Widget buildMessagesUi(BuildContext context , chatsData) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: 0.055.sw,
      ),
      itemCount: chatsData.length,
      separatorBuilder: (_, i) => 20.h.verticalSpace,
      itemBuilder: (_, i) => InkWell(
          onTap: () => Navigator.pushNamed(
                context,
                RouteName.athleteSingleChat,
                  arguments: MyArguments(
                              data:chatsData[i]['id'],
                            ),
              ),
          child: CustomCard.chatCard(context , chatsData[i])),
    );
  }

  Widget buildGroupsUi(BuildContext context , groupsData) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: 0.055.sw,
      ),
      itemCount: groupsData.length,
      separatorBuilder: (_, i) => 20.h.verticalSpace,
      itemBuilder: (_, i) => InkWell(
        onTap: () => Navigator.pushNamed(
          context,
          RouteName.athleteGroupChat,
          arguments: MyArguments(
                              data: 'New',
                            ),
        ),
        child: CustomCard.chatCard(
          context,
          groupsData[i],

          title: 'Business ABC Job Group',
        ),
      ),
    );
  }
}
