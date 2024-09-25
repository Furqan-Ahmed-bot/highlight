// ignore_for_file: prefer_const_constructors_in_immutables, unnecessary_string_interpolations

import 'dart:convert';

import 'package:highlight/features/athlete/chat/provider/chat_provider.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../../business_profile/provider/business_profile_provider.dart';
import 'business_set_schedule_view.dart';

class BusinessSingleChatView extends ConsumerStatefulWidget {
  final atheletid;
  final username; 
  BusinessSingleChatView({super.key, this.atheletid , this.username});

  @override
  ConsumerState<BusinessSingleChatView> createState() =>
      _BusinessSingleChatViewState();
}

class _BusinessSingleChatViewState
    extends ConsumerState<BusinessSingleChatView> {
  late IO.Socket socket;

  @override
  void initState() {
     
    Future.microtask(() {
       final media = ref.watch(chatsProvider).media.clear();
      ref.read(chatsProvider.notifier).getAllMessages(widget.atheletid);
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
    joinChat();
    newMessage();
  }

  joinChat() {
    socket.emit("joinChat", widget.atheletid);
  }

  leaveChat() {
    socket.emit("leaveChat", widget.atheletid);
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

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('aaa ${widget.atheletid}');
    final chatState = ref.watch(chatsProvider);
         final business = ref.watch(businessProfileProvider).user;
      final athelete = ref.watch(athleteCreateProfileProvider).atheletedata;
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: '${widget.username}',
        action: IconButton(
          onPressed: () => scheduleBottomSheet(context, widget.atheletid),
          style: IconButton.styleFrom(
            fixedSize: Size(38.w, 38.h),
            backgroundColor: context.onPrimary,
            foregroundColor: context.primary.withOpacity(0.8),
            shadowColor: context.primary.withOpacity(0.2),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                5.r,
              ),
            ),
          ),
          icon: SvgPicture.asset(
            AppAssets.svg.calendarBlue,
          ),
        ).horizontalPad(20.w),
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
            if (chatState.loading) ...[
              Utils.spinkit
            ] else ...[
              buildMessageUi(context, chatState.allMessages , athelete !=null?  athelete.id : business!.id)
            ],
            sendMessageTile(context),
          ],
        ),
      ),
    );
  }

  Widget buildMessageUi(BuildContext context, messageData , userid) {
    return Expanded(
      child: ListView.separated(
       reverse: true,
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 0.032.sh,
        ),
        itemCount: messageData.length,
        separatorBuilder: (_, i) => 16.h.verticalSpace,
        itemBuilder: (_, i) =>
            // i == 3
            // ? CustomCard.meetingSchedule(context)
            // :

            CustomCard.message(context, messages: messageData[i] , userid: userid ),
      ),
    );
  }

  Widget sendMessageTile(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final media = ref.watch(chatsProvider).media;
      final chatState = ref.watch(chatsProvider.notifier);
        final business = ref.watch(businessProfileProvider).user;


      return Container(
        width: 1.sw,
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
        padding: const EdgeInsets.all(23),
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
                          onDelete: () => chatState.removeImage(index: i),
                          image: media[i],
                        );
                      })),
            ],
            ChatTextField(
              chatId: widget.atheletid,
              userId: business!.id,
            ),
          ],
        ),
      );
    });
  }

  dynamic scheduleBottomSheet(BuildContext context, chatid) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: 1.sw,
          height: 210.h,
          decoration: BoxDecoration(
            color: context.onPrimary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.r),
              topRight: Radius.circular(15.r),
            ),
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 53.h,
                    width: 63.w,
                    decoration: BoxDecoration(
                        color: context.onPrimary,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(15.r),
                          bottomLeft: Radius.circular(30.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: context.tertiary.withOpacity(0.1),
                            offset: const Offset(-2, 2),
                            blurRadius: 15,
                          )
                        ]),
                    child: Icon(
                      Icons.close,
                      size: 30.sp,
                      color: const Color(0XFF002461),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                  ),
                  child: Column(
                    children: [
                      17.h.verticalSpace,
                      InkWell(
                        onTap: () {},
                        child: Row(
                          children: [
                            15.w.horizontalSpace,
                            SvgPicture.asset(AppAssets.svg.videoCam),
                            28.w.horizontalSpace,
                            Text(
                              AppStrings.newMeeting,
                              style: context.titleLarge.copyWith(
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        color: const Color(0XFF9BA8BB),
                        height: 36.h,
                        thickness: 1,
                      ),
                      InkWell(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => BusinessSetScheduleView(
                                      chatid: chatid,
                                    ))),
                        child: Row(
                          children: [
                            15.w.horizontalSpace,
                            SvgPicture.asset(AppAssets.svg.calendarBlue),
                            28.w.horizontalSpace,
                            Text(
                              AppStrings.setSchedule,
                              style: context.titleLarge.copyWith(
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        color: const Color(0XFF9BA8BB),
                        height: 36.h,
                        thickness: 1,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
