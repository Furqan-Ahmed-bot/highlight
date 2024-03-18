// import 'package:highlight/features/cart/state/cart_state.dart';
// import 'package:highlight/model/job_model.dart';
// import 'package:highlight/model/payment_method_model.dart';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/resources/basic_export.dart';

class CustomTiles {
  static Widget achievementTile(
    BuildContext context, {
    required AthleticAchievment achievement,
    VoidCallback? onDelete,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: colors.onPrimary,
        border: Border.all(
          color: colors.onInverseSurface.withOpacity(0.10),
        ),
        borderRadius: BorderRadius.circular(7.r),
        boxShadow: G.primaryShadow(context),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                AppAssets.svg.medal,
              ),
              10.w.horizontalSpace,
              Text(
                achievement.medals,
                style: textStyles.titleMedium,
              ),
              Container(
                color: colors.outline,
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                width: 1,
                height: 32.h,
              ),
              Text(
                achievement.name,
                style: textStyles.titleMedium,
              ),
            ],
          ),
          SizedBox.square(
            dimension: 22.h,
            child: IconButton(
              onPressed: onDelete ?? () {},
              style: IconButton.styleFrom(
                padding: EdgeInsets.zero,
                backgroundColor: Colors.red,
                fixedSize: Size(
                  22.w,
                  22.h,
                ),
              ),
              iconSize: 15,
              icon: Icon(
                Icons.close,
                color: colors.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget addAchievementTile(
    BuildContext context, {
    VoidCallback? onTap,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.onPrimary,
          border: Border.all(
            color: colors.onInverseSurface.withOpacity(0.10),
          ),
          borderRadius: BorderRadius.circular(7.r),
          boxShadow: G.primaryShadow(context),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7.r),
          child: DottedBorder(
            color: colors.outline,
            dashPattern: const [7, 7],
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_circle,
                  color: colors.outline,
                  size: 24.sp,
                ),
                10.w.horizontalSpace,
                Text(
                  AppStrings.addAchievementMore,
                  style: textStyles.bodySmall?.copyWith(
                    color: colors.outline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget radioTextTile(
    context, {
    required String text,
    required bool isSelected,
    VoidCallback? onTap
  }) {
    final textStyles = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child:  CustomRadionButton(
              value: isSelected,
            ),
          ),
          18.w.horizontalSpace,
          SizedBox(
            width: 300.w,
            child: Text(
              text,
              style: textStyles.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
