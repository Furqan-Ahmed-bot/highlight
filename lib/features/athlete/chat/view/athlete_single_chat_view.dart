// ignore_for_file: prefer_const_constructors, unnecessary_brace_in_string_interps

import 'dart:convert';

import 'package:highlight/resources/basic_export.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../../business/business_profile/provider/business_profile_provider.dart';
import '../../athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../provider/chat_provider.dart';

class AthleteSingleChatView extends ConsumerStatefulWidget {
  final chatId;
  final username;
  const AthleteSingleChatView({super.key , this.chatId ,this.username});

  @override
  ConsumerState<AthleteSingleChatView> createState() => _AthleteSingleChatViewState();
}

class _AthleteSingleChatViewState extends ConsumerState<AthleteSingleChatView> {

   late IO.Socket socket;



     @override
  void initState() {
    Future.microtask((){
        ref.read(chatsProvider.notifier).getAllMessages(widget.chatId);  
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
    socket.emit("joinChat", widget.chatId);
  }

    leaveChat() {
    socket.emit("leaveChat", widget.chatId);
  }

   newMessage(){
    //  final chatState = ref.watch(chatsProvider);
     socket.on('newMessage', (data){
       if (mounted) {
   
      ref.read(chatsProvider.notifier).updateNewMessage(json.decode(data));
    }
       
     });
   }


      @override
  void dispose() {
    leaveChat();
    // socket.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print( " Fjf  ${widget.chatId}");
     final chatState = ref.watch(chatsProvider);
     final business = ref.watch(businessProfileProvider).user;
      final athelete = ref.watch(athleteCreateProfileProvider).atheletedata;
         final media = ref.watch(chatsProvider).media;
           final chatProvider = ref.watch(chatsProvider.notifier);
       
  
 
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: '${widget.username}',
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
             
            Expanded(
              child:
               chatState.loading?
               Utils.spinkit:
               ListView.separated(
                reverse: true,
                padding: EdgeInsets.symmetric(
                  horizontal: 0.055.sw,
                  vertical: 0.032.sh,
                ),
                itemCount:  chatState.allMessages.length,
                separatorBuilder: (_, i) => 16.h.verticalSpace,
                itemBuilder: (_, i) => CustomCard.message(context, isMe: i > 1 , messages:  chatState.allMessages[i] , userid: athelete !=null?  athelete.id : business!.id ),
              ),
            ),
            Column(
              children: [
                SizedBox(
                  height: 20,
                ),
             
                  if (media.isNotEmpty) ...[
              SizedBox(
                  height: 0.2.sh,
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
                  padding: const EdgeInsets.all(23),
                  child: ChatTextField(chatId: widget.chatId, userId : athelete!.id),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
