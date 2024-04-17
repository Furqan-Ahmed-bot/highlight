import 'package:highlight/resources/basic_export.dart';

class BusinessCreateGroupChatView extends StatelessWidget {
  BusinessCreateGroupChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.createGroup,
        titleColor: context.primary,
      ),
      body: Column(
        children: [
          AuthTextField(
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
            child: ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: 0.055.sw,
                vertical: 20.h,
              ),
              itemCount: 15,
              separatorBuilder: (_, i) => Divider(
                color: const Color(0xff9BA8BB),
                height: 20.h,
              ),
              itemBuilder: (_, i) => contactTile(context),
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
          onTap: () {
            Navigator.popAndPushNamed(
              context,
              RouteName.businessGroupChat,
            );
          },
          bgColor: context.primary,
          text: AppStrings.createGroup,
        ),
      ),
    );
  }

  Widget contactTile(BuildContext context) {
    ValueNotifier<bool> added = ValueNotifier(false);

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
                  'Jane Cooper',
                  style: context.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                7.h.verticalSpace,
                Text(
                  '23, Male, New York',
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
              onTap: () => added.value = !added.value,
              fixedSize: Size(113.w, 32.h),
              padding: EdgeInsets.zero,
              bgColor: _added ? context.onPrimary : context.primary,
              bdColor: !_added ? context.onPrimary : context.primary,
              widget: Text(
                _added ? AppStrings.removeMember : AppStrings.addMember,
                style: context.labelSmall.copyWith(
                  color: _added ? context.primary : context.onPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          },
        )
      ],
    );
  }
}
