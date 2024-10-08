// import 'package:highlight/features/cart/state/cart_state.dart';
// import 'package:highlight/model/job_model.dart';
// import 'package:highlight/model/payment_method_model.dart';
// ignore_for_file: sized_box_for_whitespace, prefer_const_constructors

import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/resources/basic_export.dart';

class CustomTiles {
  static Widget achievementTile(
    BuildContext context, {
    required AthleticAchievment achievement,
    VoidCallback? onDelete,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: context.onPrimary,
        border: Border.all(
          color: context.onInverseSurface.withOpacity(0.10),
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
                style: context.titleMedium,
              ),
              Container(
                color: context.outline,
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                width: 1,
                height: 32.h,
              ),
              Text(
                achievement.name,
                style: context.titleMedium,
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
                color: context.onPrimary,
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
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: context.onPrimary,
          border: Border.all(
            color: context.onInverseSurface.withOpacity(0.10),
          ),
          borderRadius: BorderRadius.circular(7.r),
          boxShadow: G.primaryShadow(context),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7.r),
          child: DottedBorder(
            color: context.outline,
            dashPattern: const [7, 7],
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_circle,
                  color: context.outline,
                  size: 24.sp,
                ),
                10.w.horizontalSpace,
                Text(
                  AppStrings.addAchievementMore,
                  style: context.bodySmall?.copyWith(
                    color: context.outline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget radioTextTile(BuildContext context,
      {required String text, required bool isSelected, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: CustomRadionButton(
              value: isSelected,
            ),
          ),
          18.w.horizontalSpace,
          SizedBox(
            width: 300.w,
            child: Text(
              text,
              style: context.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget searchTile(
    BuildContext context, {
    required VoidCallback? onFilterTap,
    EdgeInsetsGeometry? padding,
  }) {
    return Padding(
      padding:
          padding ?? EdgeInsets.symmetric(horizontal: 0.055.sw, vertical: 30.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 44.h,
            width: 328.w,
            child: SearchFilterField(
              hint: AppStrings.searchHint,
              // readOnly: true,
              // onTap: () =>
              //     Navigator.pushNamed(context, RouteName.searchAthlete),
            ),
          ),
          InkWell(
            onTap: onFilterTap,
            child: Container(
              height: 44.h,
              width: 44.w,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(7.r),
                border: Border.all(
                  color: context.primary.withOpacity(0.1),
                ),
                color: context.onPrimary,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 18,
                    offset: const Offset(0, 12),
                    color: context.shadow.withOpacity(
                      0.16,
                    ),
                  )
                ],
              ),
              child: SvgPicture.asset(AppAssets.svg.filter),
            ),
          )
        ],
      ),
    );
  }

  static Widget athleteSuggestion(BuildContext context, data) {
    return Container(
      decoration: G.cardDecoration1(context),
      padding: [20.h, 20.w].symetricPad(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              RouteName.athleteProfile,
              arguments: MyArguments(
                athleteid: data['id'],
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  height: 60,
                  width: 60,
                  child: ClipOval(
                    child: Image(
                      image: NetworkImage(
                        data['profilePicture'].toString(),
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                12.w.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 120,
                      child: Text(
                        '${data['fullName']}',
                        style: context.labelLarge,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    7.h.verticalSpace,
                    Text(
                      'Athletics',
                      style: context.bodySmall.copyWith(
                        color: context.secondary,
                      ),
                    ),
                    7.h.verticalSpace,
                    Container(
                      width: 120,
                      child: Text(
                        '${data['address']}',
                        style: context.bodySmall.copyWith(
                          color: context.outline,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          CustomTextButton(
            onTap: () => CustomDialog.premiumSubscriptionAlert(
              context,
              onCancel: () => Navigator.pop(context),
              onConfirm: () => CustomDialog.buyPremiumConfirmation(
                context,
                onCancel: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                onConfirm: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pushNamed(
                    context,
                    RouteName.businessBuyPremiumView,
                  );
                },
              ),
            ),
            fixedSize: Size(113.w, 32.h),
            bgColor: context.primary,
            widget: Text(
              AppStrings.message,
              style: context.labelSmall.copyWith(
                color: context.onPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
