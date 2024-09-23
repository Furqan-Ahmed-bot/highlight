// ignore_for_file: must_be_immutable, prefer_const_constructors_in_immutables, unnecessary_string_interpolations, prefer_const_constructors

import 'package:highlight/features/athlete/chat/state/chat_state.dart';
import 'package:highlight/resources/basic_export.dart';
import '../provider/chat_provider.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class AthleteChatFragmentView extends ConsumerStatefulWidget {
  AthleteChatFragmentView({super.key});

  @override
  ConsumerState<AthleteChatFragmentView> createState() =>
      _AthleteChatFragmentViewState();
}

class _AthleteChatFragmentViewState
    extends ConsumerState<AthleteChatFragmentView> {
  late IO.Socket socket;
  final List<String> tabs = [
    'Messages',
    'Groups',
  ];
  ValueNotifier<int> currentTabIndex = ValueNotifier(0);

  @override
  void initState() {
    Future.microtask(() {
      ref.read(chatsProvider.notifier).getAllChats();
      ref.read(chatsProvider.notifier).getAllGroups();
    });

    _connectToSocket();

    super.initState();
  }

  void _connectToSocket() {
    socket = IO.io(
      '${AppConfig.socketUrl}',
      IO.OptionBuilder()
          .setTransports(['websocket']) // for Flutter or Dart VM
          .setExtraHeaders({
            'Authorization': 'Bearer ${UserAuth.token}'
          }) // Add authorization header
          .disableAutoConnect() // disable auto-connection
          .build(),
    );
    socket.connect();
    updateChat();
  }

  updateChat() {
    socket.on('updateChat', (data) {
      if(mounted){
            print(' Updated Athlete Data ${data}');
       ref.read(chatsProvider.notifier).updateChatWithNewMessage(data);
      }
   
    });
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
              child: chatState.loading
                  ? Utils.spinkit
                  : currentIndex == 0
                      ? buildMessagesUi(context, chatState.allChats)
                      : buildGroupsUi(context, chatState.allGroups),
            ),
          ],
        );
      },
    );
  }

  Widget buildMessagesUi(BuildContext context, chatsData) {
    return ListView.separated( 
      padding: EdgeInsets.symmetric(
        horizontal: 0.055.sw,
      ),
      itemCount: chatsData.length,
      separatorBuilder: (_, i) => 20.h.verticalSpace,
      itemBuilder: (_, i) =>
      
       chatsData[i]['lastMessage'] == null?
       Container():
       InkWell(
          onTap: () => Navigator.pushNamed(
                context,
                RouteName.athleteSingleChat,
                arguments: MyArguments(
                  data: chatsData[i]['id'],
                  otherData: chatsData[i]['name']

                ),
              ),
          child: CustomCard.chatCard(context, chatsData[i])),
    );
  }

  Widget buildGroupsUi(BuildContext context, groupsData) {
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
                data: groupsData[i]['id'],
                otherData: groupsData[i]['name']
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
