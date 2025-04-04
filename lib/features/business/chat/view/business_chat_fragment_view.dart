// ignore_for_file: unnecessary_string_interpolations, unnecessary_brace_in_string_interps, prefer_const_constructors_in_immutables

import 'package:highlight/resources/basic_export.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../../athlete/chat/provider/chat_provider.dart';

late IO.Socket socket;

class BusinessChatFragmentView extends ConsumerStatefulWidget {
  BusinessChatFragmentView({super.key});

  @override
  ConsumerState<BusinessChatFragmentView> createState() => _BusinessChatFragmentViewState();
}

class _BusinessChatFragmentViewState extends ConsumerState<BusinessChatFragmentView> {
  final List<String> tabs = [
    'Messages',
    'Groups',
  ];

  @override
  void initState() {
    Future.microtask(() {
      ref.read(chatsProvider.notifier).getAllChats();
      ref.read(chatsProvider.notifier).getAllGroups();

      _connectToSocket();
    });

    super.initState();
  }

  @override
  void dispose() {
    socket.disconnect();
    super.dispose();
  }

  void _connectToSocket() {
    socket = IO.io(
      '${AppConfig.socketUrl}',
      IO.OptionBuilder()
          .setTransports(['websocket']) // for Flutter or Dart VM
          .setExtraHeaders({'Authorization': 'Bearer ${authToken}'}) // Add authorization header
          .disableAutoConnect() // disable auto-connection
          .build(),
    );
    socket.connect();
    updateChat();
  }

  updateChat() {
    socket.on('updateChat', (data) {
      if (mounted) {
        ref.read(chatsProvider.notifier).updateChatWithNewMessage(data);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatsProvider);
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
            if (chatState.loading) ...[
              Utils.spinkit,
              Utils.spinkit
            ] else ...[
              buildMessagesUi(context, chatState.allChats),
              buildGroupsUi(context, chatState.allGroups),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildMessagesUi(BuildContext context, chatData) {
    return Stack(
      children: [
        ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: 0.055.sw,
          ),
          itemCount: chatData.length,
          separatorBuilder: (_, i) => 20.h.verticalSpace,
          itemBuilder: (_, i) => InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                RouteName.businessSingleChat,
                arguments: MyArguments(data: chatData[i]['id'], otherData: chatData[i]['name']),
              );
            },
            child: CustomCard.chatCard(
              context,
              chatData[i],
              title: 'Darlene Robertson',
            ),
          ),
        ),
        // Positioned(
        //   right: 24.w,
        //   bottom: 10.h,
        //   child: addButton(
        //     context,
        //     () => Navigator.pushNamed(
        //       context,
        //       RouteName.businessStartNewChat,
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget buildGroupsUi(BuildContext context, groupData) {
    return Stack(
      children: [
        ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: 0.055.sw,
          ),
          itemCount: groupData.length,
          separatorBuilder: (_, i) => 20.h.verticalSpace,
          itemBuilder: (_, i) => InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.businessGroupChat,
              arguments: MyArguments(data: groupData[i]['id'], otherData: groupData[i]['name']),
            ),
            child: CustomCard.chatCard(
              context,
              groupData[i],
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
