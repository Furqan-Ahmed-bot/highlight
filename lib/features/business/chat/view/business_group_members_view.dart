// ignore_for_file: avoid_print, unused_local_variable

import 'package:highlight/features/athlete/chat/provider/chat_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessGroupMemberView extends ConsumerStatefulWidget {
  final chatId;
  const BusinessGroupMemberView({super.key, this.chatId});

  @override
  ConsumerState<BusinessGroupMemberView> createState() => _BusinessGroupMemberViewState();
}

class _BusinessGroupMemberViewState extends ConsumerState<BusinessGroupMemberView> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(chatsProvider.notifier).getAllGroupMembers(widget.chatId);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatsProvider);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.groupMembers,
        titleColor: context.primary,
      ),
      body: chatState.loading
          ? Utils.spinkit
          : ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: 0.055.sw,
                vertical: 30.h,
              ),
              itemCount: chatState.allGroupMembers.length,
              separatorBuilder: (_, i) => chatState.allGroupMembers[i]['exitedAt'] == null
                  ? Divider(
                      color: const Color(0xff9BA8BB),
                      height: 20.h,
                    )
                  : Container(),
              itemBuilder: (_, i) {
                return chatState.allGroupMembers[i]['exitedAt'] == null
                    ? groupMemberTile(context, isAdmin: i == 0, groupMembers: chatState.allGroupMembers[i])
                    : Container();
              }),
    );
  }

  Widget groupMemberTile(BuildContext context, {bool isAdmin = false, groupMembers}) {
    ValueNotifier<bool> added = ValueNotifier(false);
    return Consumer(builder: (context, WidgetRef ref, child) {
      final chatProvider = ref.read(chatsProvider.notifier);
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(
                height: 40,
                width: 40,
                child: ClipOval(
                  child: Image.network(
                    groupMembers['User']['profilePicture'],
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              16.w.horizontalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${groupMembers['User']['fullName']}',
                    style: context.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  7.h.verticalSpace,
                  Text(
                    '${groupMembers['User']['email']}',
                    style: context.bodySmall?.copyWith(
                      color: context.outline,
                    ),
                  ),
                ],
              )
            ],
          ),
          if (groupMembers['isAdmin'] == true)
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 6.h,
                horizontal: 13.w,
              ),
              decoration: BoxDecoration(
                  border: Border.all(
                    color: context.primary,
                  ),
                  borderRadius: BorderRadius.circular(7.r),
                  color: context.onPrimary,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                      color: context.surface.withOpacity(0.1),
                    ),
                  ]),
              child: Text(
                'Admin',
                style: context.labelSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          if (groupMembers['isAdmin'] == true)
            ...[]
          else ...[
            ValueListenableBuilder(
              valueListenable: added,
              builder: (_, _added, c) {
                return CustomTextButton(
                  onTap: () {
                    added.value = true;

                    chatProvider.removeGroupMembers(groupMembers['userId'], context, groupMembers['chatId']);
                  },
                  fixedSize: Size(113.w, 32.h),
                  padding: EdgeInsets.zero,
                  bgColor: added.value == false ? context.primary : context.onPrimary,
                  bdColor: context.primary,
                  widget: Text(
                    added.value == false ? 'Remove' : 'Removed',
                    style: context.labelSmall.copyWith(
                      color: added.value == false ? context.onPrimary : context.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            )
          ]
        ],
      );
    });
  }
}
