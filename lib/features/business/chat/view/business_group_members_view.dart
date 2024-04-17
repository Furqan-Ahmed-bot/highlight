import 'package:highlight/resources/basic_export.dart';

class BusinessGroupMemberView extends StatelessWidget {
  const BusinessGroupMemberView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.groupMembers,
        titleColor: context.primary,
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        itemCount: 15,
        separatorBuilder: (_, i) => Divider(
          color: const Color(0xff9BA8BB),
          height: 20.h,
        ),
        itemBuilder: (_, i) => groupMemberTile(context, isAdmin: i == 0),
      ),
    );
  }

  Widget groupMemberTile(BuildContext context, {bool isAdmin = false}) {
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
        if (isAdmin)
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
          )
      ],
    );
  }
}
