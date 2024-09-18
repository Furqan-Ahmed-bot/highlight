// ignore_for_file: prefer_const_constructors

import 'dart:convert';

import 'package:highlight/resources/basic_export.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../provider/chat_provider.dart';

class AthleteGroupChatView extends ConsumerStatefulWidget {
  final chatId;
  const AthleteGroupChatView({super.key , this.chatId});

  @override
  ConsumerState<AthleteGroupChatView> createState() => _AthleteGroupChatViewState();
}

class _AthleteGroupChatViewState extends ConsumerState<AthleteGroupChatView> {

   late IO.Socket socket;
  @override
  void initState() {
     Future.microtask((){
         ref.read(chatsProvider.notifier).getAllMessages(widget.chatId); 
         _connectToSocket(); 
    });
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
    joinChat();
    newMessage();
  }

    joinChat() {
    socket.emit("joinChat", widget.chatId);
  }

  leaveChat() {
    socket.emit("leaveChat", widget.chatId);
  }

  void newMessage() {
    socket.on('newMessage', (data) {
      if (mounted) {
        print('Business Data ${json.encode(data)}');
        ref.read(chatsProvider.notifier).updateNewMessage(json.decode(data));
      }
    });
  }

  @override
  void dispose() {
    leaveChat();
    // TODO: implement dispose
    super.dispose();
  }
    
  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatsProvider);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: 'Business ABC Job Group',
        titleColor: context.primary,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 30.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
          color: context.onPrimary,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, -6),
              blurRadius: 25,
              color: context.surface.withOpacity(.12),
            )
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 20.h,
                horizontal: 24.w,
              ),
              // height: 80.h,
              child: Column(
                children: [
                  SizedBox(
                    height: 30,
                    child: Row(
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              AppAssets.svg.groupChat,
                            ),
                            10.w.horizontalSpace,
                            Text(
                              AppStrings.groupMembers,
                              style: context.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () => Navigator.pushNamed(
                              context,
                              RouteName.athleteGroupMember,
                            ),
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: List.generate(
                                5,
                                (i) => Positioned(
                                  right: 15.w * i,
                                  child: CustomImages.userAvatar(
                                    context,
                                    height: 30.h,
                                    width: 30.w,
                                    borderLinearWidth: 0,
                                    borderWhiteWidth: 2,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    color: const Color(0xff9BA8BB),
                    height: 20.h,
                    thickness: 1,
                  ),
                ],
              ),
            ),


            chatState.loading?
            Utils.spinkit:
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: 0.055.sw,
                  vertical: 0.016.sh,
                ),
                itemCount:  chatState.allMessages.length,
                separatorBuilder: (_, i) => 16.h.verticalSpace,
                itemBuilder: (_, i) => CustomCard.message(context, isMe: i > 1 , messages: chatState.allMessages[i]),
              ),
            ),
            Container(
              width: 1.sw,
              height: 103.h,
              decoration: BoxDecoration(
                color: context.onPrimary,
                boxShadow: [
                  BoxShadow(
                    color: context.surface.withOpacity(0.06),
                    offset: const Offset(0, -6),
                    blurRadius: 20,
                  ),
                ],
              ),
              padding:  EdgeInsets.all(23),
              child: ChatTextField(chatId:  widget.chatId)
            ),
          ],
        ),
      ),
    );
  }
}
