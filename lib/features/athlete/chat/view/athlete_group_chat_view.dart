// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:highlight/resources/basic_export.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../../athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../provider/chat_provider.dart';

class AthleteGroupChatView extends ConsumerStatefulWidget {
  final chatId;
  final groupName;
  const AthleteGroupChatView({super.key , this.chatId , this.groupName});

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
          final athelete = ref.watch(athleteCreateProfileProvider).atheletedata;
           final media = ref.watch(chatsProvider).media;
     final chatProvider = ref.watch(chatsProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: '${widget.groupName}',
        titleColor: context.primary,
        onLeadingTap: (){
              final media = ref.watch(chatsProvider).media.clear();
               Navigator.pop(context);
        }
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
                               children: [
                      Text('View All')
                    ]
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
                reverse: true,
                padding: EdgeInsets.symmetric(
                  horizontal: 0.055.sw,
                  vertical: 0.016.sh,
                ),
                itemCount:  chatState.allMessages.length,
                separatorBuilder: (_, i) => 16.h.verticalSpace,
                itemBuilder: (_, i) => CustomCard.message(context, isMe: i > 1 , messages: chatState.allMessages[i] , userid: athelete!.id ),
              ),
            ),
            Container(
              width: 1.sw,
              // height: 103.h,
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
              child: Column(
                children: [
                    if (media.isNotEmpty) ...[
              SizedBox(
                  height: 0.3.sh,
                  width: 1.sw,
                  child: GridView.builder(
                      padding: EdgeInsets.all(0),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              mainAxisExtent: 110),
                      itemCount: media.length >= 6 ? 6 : media.length,
                      itemBuilder: (_, i) {
                        return CustomImages.imageBox(
                          context,
                          onDelete: () => chatProvider.removeImage(index: i),
                          image: media[i],
                        );
                      })),
            ],
                  ChatTextField(chatId:  widget.chatId , userId:  athelete!.id,),
                ],
              )
            ),
          ],
        ),
      ),
    );
  }
}
