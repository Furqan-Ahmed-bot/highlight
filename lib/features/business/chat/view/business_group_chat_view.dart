// ignore_for_file: unused_local_variable, avoid_print, prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:convert';

import 'package:highlight/features/athlete/chat/state/chat_state.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../../../athlete/chat/provider/chat_provider.dart';
import '../../business_profile/provider/business_profile_provider.dart';
import 'business_chat_fragment_view.dart';
import 'business_edit_group_view.dart';

class BusinessGroupChatView extends ConsumerStatefulWidget {
  final chatId;
  final groupName;
  const BusinessGroupChatView({super.key, this.chatId, this.groupName});

  @override
  ConsumerState<BusinessGroupChatView> createState() => _BusinessGroupChatViewState();
}

class _BusinessGroupChatViewState extends ConsumerState<BusinessGroupChatView> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(chatsProvider.notifier).getAllMessages(widget.chatId);
      _connectToSocket();
    });
    super.initState();
  }

  void _connectToSocket() {
    // socket = IO.io(
    //   '${AppConfig.socketUrl}',
    //   IO.OptionBuilder()
    //       .setTransports(['websocket']) // for Flutter or Dart VM
    //       .setExtraHeaders({'Authorization': 'Bearer ${UserAuth.token}'}) // Add authorization header
    //       .disableAutoConnect() // disable auto-connection
    //       .build(),
    // );
    // socket.connect();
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
    print('chat id ${widget.chatId}');
    final chatState = ref.watch(chatsProvider);
    final business = ref.watch(businessProfileProvider).user;

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        onLeadingTap: () {
          // final media = ref.watch(chatsProvider).media.clear();
          Navigator.pop(context);
        },
        title: '${widget.groupName}',
        action: IconButton(
          onPressed: () => groupOptionsSheet(context, widget.chatId),
          icon: Icon(
            Icons.more_vert,
            color: context.tertiary,
          ),
        ),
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
        child: chatState.loading
            ? Utils.spinkit
            : Column(
                children: [
                  groupBar(context, widget.chatId),
                  builMessagesUi(context, chatState.allMessages, business!.id),
                  sendMessageBar(context, business!.id),
                ],
              ),
      ),
    );
  }

  Widget groupBar(BuildContext context, chatId) {
    return Column(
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
                    RouteName.businessGroupMember,
                    arguments: MyArguments(
                      data: chatId,
                    ),
                  ),
                  child: Stack(alignment: Alignment.topRight, children: [Text('View All')]),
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
    ).symetricPad(20.h, 24.w);
  }

  Widget builMessagesUi(BuildContext context, messagesData, businessid) {
    return Expanded(
      child: ListView.separated(
        reverse: true,
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 0.016.sh,
        ),
        itemCount: messagesData.length,
        separatorBuilder: (_, i) => 16.h.verticalSpace,
        itemBuilder: (_, i) => CustomCard.message(context, isMe: i > 1, messages: messagesData[i], userid: businessid),
      ),
    );
  }

  Widget sendMessageBar(BuildContext context, businessid) {
    final media = ref.watch(chatsProvider).media;
    final chatState = ref.watch(chatsProvider.notifier);
    return Container(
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
      padding: const EdgeInsets.all(23),
      child: Column(
        children: [
          if (media.isNotEmpty) ...[
            SizedBox(
                height: 0.3.sh,
                width: 1.sw,
                child: GridView.builder(
                    padding: EdgeInsets.all(0),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, mainAxisExtent: 110),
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
            chatId: widget.chatId,
            userId: businessid,
          ),
        ],
      ),
    );
  }

  dynamic groupOptionsSheet(BuildContext context, chatId) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Consumer(builder: (context, WidgetRef ref, child) {
          final chatProvider = ref.read(chatsProvider.notifier);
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
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => BusinessEditGroupChatView(
                                        chatId: chatId,
                                      ))),
                          child: Row(
                            children: [
                              15.w.horizontalSpace,
                              SvgPicture.asset(AppAssets.svg.editProfile),
                              28.w.horizontalSpace,
                              Text(
                                AppStrings.editGroup,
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
                          onTap: () => CustomDialog.delete(
                            context,
                            subTitle: AppStrings.deleteGroupSubTitle,
                            onDelete: () {
                              chatProvider.deleteGroup(chatId, context);
                            },
                          ),
                          child: Row(
                            children: [
                              15.w.horizontalSpace,
                              SvgPicture.asset(AppAssets.svg.binRed),
                              28.w.horizontalSpace,
                              Text(
                                AppStrings.deleteGroup,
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
                )
              ],
            ),
          );
        });
      },
    );
  }
}
