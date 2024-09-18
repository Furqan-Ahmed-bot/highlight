// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:highlight/features/athlete/chat/provider/chat_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessEditGroupChatView extends ConsumerStatefulWidget {
  final chatId;
  BusinessEditGroupChatView({super.key , this.chatId});

  @override
  ConsumerState<BusinessEditGroupChatView> createState() => _BusinessEditGroupChatViewState();
}

class _BusinessEditGroupChatViewState extends ConsumerState<BusinessEditGroupChatView> {
  
   @override
  void initState() {
    Future.microtask((){
       ref.read(chatsProvider.notifier).getNonParticipants(widget.chatId);
    });
    super.initState();
  }

  final groupNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatsProvider);
    final chatProvider = ref.watch(chatsProvider.notifier);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.editGroup,
        titleColor: context.primary,
      ),
      body: Column(
        children: [
          AuthTextField(
            controller: groupNameController,
            label: AppStrings.groupName,
            hint: AppStrings.enteryourGroupName,
          ).symetricPad(
            30.h,
            24.w,
          ),
          Row(
            children: [
              SvgPicture.asset(
                AppAssets.svg.groupChat,
              ),
              10.w.horizontalSpace,
              Text(
                AppStrings.addMembers,
                style: context.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ).horizontalPad(24.w),
          10.h.verticalSpace,
          Divider(
            color: const Color(0xff9BA8BB),
            height: 1.h,
            indent: 24.w,
            endIndent: 24.w,
          ),

          chatState.loading?Utils.spinkit:
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: 0.055.sw,
                vertical: 20.h,
              ),
              itemCount: chatState.allNonParticipants.length,
              separatorBuilder: (_, i) => Divider(
                color: const Color(0xff9BA8BB),
                height: 20.h,
              ),
              itemBuilder: (_, i) => contactTile(context ,  chatState.allNonParticipants[i] , widget.chatId),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: CustomTextButton(
          loader: chatState.secondaryLoder? true: false,
          onTap: () {
            // Navigator.pop(context);
          chatProvider.editGroup(groupNameController.text, widget.chatId, context);
          },
          bgColor: context.primary,
          text: AppStrings.save,
        ),
      ),
    );
  }

  Widget contactTile(BuildContext context , participantsData , chatid) {
    ValueNotifier<bool> added = ValueNotifier(false);

    return 
    Consumer(builder: (context, WidgetRef ref, child) {
      final chatProvider = ref.watch(chatsProvider.notifier);
      return
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CustomImages.userAvatar(
              context,
              height: 60.h,
              width: 60.w,
              borderLinearWidth: 4,
              borderWhiteWidth: 1.5,
            ),
            16.w.horizontalSpace,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${participantsData['fullName']}',
                  style: context.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                7.h.verticalSpace,
                Text(
                  '${participantsData['email']}',
                  style: context.bodySmall?.copyWith(
                    color: context.outline,
                  ),
                ),
              ],
            )
          ],
        ),
        ValueListenableBuilder(
          valueListenable: added,
          builder: (_, _added, c) {
            return CustomTextButton(
              onTap: (){
                 added.value = true;
               
                  chatProvider.addGroupMembers(participantsData['id'], context, chatid);
                
              },
              fixedSize: Size(113.w, 32.h),
              padding: EdgeInsets.zero,
              bgColor: _added ? context.onPrimary : context.primary,
              bdColor: !_added ? context.onPrimary : context.primary,
              widget: Text(
                _added ? 'Added' : AppStrings.addMember,
                style: context.labelSmall.copyWith(
                  color: _added ? context.primary : context.onPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          },
        )
      ],
    );});
  }
}
