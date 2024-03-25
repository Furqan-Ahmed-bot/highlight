import 'package:highlight/resources/basic_export.dart';

class GroupMemberView extends StatelessWidget {
  const GroupMemberView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.groupMembers,
        titleColor: colors.primary,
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
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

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
                  style: textStyles.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                7.h.verticalSpace,
                Text(
                  '23, Male, New York',
                  style: textStyles.bodySmall?.copyWith(
                    color: colors.outline,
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
                  color: colors.primary,
                ),
                borderRadius: BorderRadius.circular(7.r),
                color: colors.onPrimary,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                    color: colors.surface.withOpacity(0.1),
                  ),
                ]),
            child: Text(
              'Admin',
              style: textStyles.labelSmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          )
      ],
    );
  }
}
