// ignore_for_file: prefer_const_constructors_in_immutables, unused_local_variable

import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/chat/provider/chat_provider.dart';
import '../../business_home_fragment/provder/business_home_provider.dart';

class BusinessCreateGroupChatView extends ConsumerStatefulWidget {
  BusinessCreateGroupChatView({super.key});

  @override
  ConsumerState<BusinessCreateGroupChatView> createState() =>
      _BusinessCreateGroupChatViewState();
}

class _BusinessCreateGroupChatViewState
    extends ConsumerState<BusinessCreateGroupChatView> {
  final groupNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(chatsProvider).addAndRemoveMembers.clear();
      ref.read(businessHomeProvider.notifier).getAllAthleteData(true);
    });
  }

  

  @override
  Widget build(BuildContext context) {
    final getAllAthletes = ref.watch(businessHomeProvider);
    final chatProvider = ref.watch(chatsProvider.notifier);
    final chatState = ref.watch(chatsProvider);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.createGroup,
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
          Expanded(
            child: getAllAthletes.loading
                ? Utils.spinkit
                : ListView.separated(
                    padding: EdgeInsets.symmetric(
                      horizontal: 0.055.sw,
                      vertical: 20.h,
                    ),
                    itemCount: getAllAthletes.allAthelete.length,
                    separatorBuilder: (_, i) => Divider(
                      color: const Color(0xff9BA8BB),
                      height: 20.h,
                    ),
                    itemBuilder: (_, i) =>
                        contactTile(context, getAllAthletes.allAthelete[i]),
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
          loader: chatState.loading ? true : false,
          onTap: () {
            if (groupNameController.text.isEmpty) {
              Utils.warningBar(
                  context: context, message: 'Please Enter Group Name');
            } else {
              chatProvider.createGroup(groupNameController.text, context);
            }
          },
          bgColor: context.primary,
          text: AppStrings.createGroup,
        ),
      ),
    );
  }

  Widget contactTile(BuildContext context, membersData) {
    ValueNotifier<bool> added = ValueNotifier(false);

    return Consumer(builder: (context, WidgetRef ref, child) {
      final chatProvider = ref.watch(chatsProvider.notifier);
      final chatState = ref.watch(chatsProvider);

      return Row(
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
                    '${membersData['fullName']}',
                    style: context.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  7.h.verticalSpace,
                  Text(
                    '${membersData['email']}',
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
                onTap: () {
                  added.value = !added.value;
                  chatProvider.addAndRemoveGroupMembers(membersData['id']);
                },
                fixedSize: Size(113.w, 32.h),
                padding: EdgeInsets.zero,
                bgColor:
                    chatState.addAndRemoveMembers.contains(membersData['id'])
                        ? context.onPrimary
                        : context.primary,
                bdColor:
                    chatState.addAndRemoveMembers.contains(membersData['id'])
                        ? context.onPrimary
                        : context.primary,
                widget: Text(
                  chatState.addAndRemoveMembers.contains(membersData['id'])
                      ? AppStrings.removeMember
                      : AppStrings.addMember,
                  style: context.labelSmall.copyWith(
                    color: chatState.addAndRemoveMembers
                            .contains(membersData['id'])
                        ? context.primary
                        : context.onPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            },
          )
        ],
      );
    });
  }
}
