// ignore_for_file: unnecessary_string_interpolations

import 'package:highlight/resources/basic_export.dart';

import '../../athlete_create_profile/provider/athlete_create_profile_provider.dart';

class AthleteMyProfileView extends StatelessWidget {
  const AthleteMyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final user = ref.watch(athleteCreateProfileProvider).atheletedata;
      return ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
          mainDetailBox(context),
          20.h.verticalSpace,
          secondaryDetailBox(context),
          20.h.verticalSpace,
          if (user!.userGallery!.isNotEmpty) ...[
            Text(
              AppStrings.photosVideos,
              style: context.labelLarge.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            16.h.verticalSpace,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  mainAxisExtent: 117),
              itemCount: user.userGallery!.length,
              itemBuilder: (_, i) {
                return Container(
                  height: 117.h,
                  width: 117.w,
                  decoration: BoxDecoration(
                    color: context.primary,
                    borderRadius: BorderRadius.circular(7.r),
                    image: DecorationImage(
                      image: NetworkImage(user.userGallery![i].path.toString()),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      );
    });
  }

  Widget mainDetailBox(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final user = ref.watch(athleteCreateProfileProvider).atheletedata;

      int totalMedalCount =
          user!.userAthleticAchievements!.fold(0, (previousValue, element) {
        return previousValue + (element.medalCount as int? ?? 0);
      });
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: G.cardDecoration1(context),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 50,
                  width: 50,
                  child: ClipOval(
                    child: Image.network(user!.profilePicture.toString()),
                  ),
                ),
                15.w.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${user!.fullName}',
                      style: context.labelLarge.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      'Athletics',
                      style: context.bodySmall.copyWith(
                        color: context.secondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      '${user.address}',
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    2.h.verticalSpace,
                    Text(
                      '${user!.email}',
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    2.h.verticalSpace,
                    Text(
                      '${user!.phoneNumber}',
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            G.divider(context, h: 38.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                detailCountBox(
                  context,
                  AppAssets.svg.footBall,
                  '${user.athleteInfo!.sportSubCategory!.name}',
                  // AppStrings.football,
                ),
                SizedBox(
                  height: 46.h,
                  child: VerticalDivider(
                    thickness: 1,
                    width: 78.w,
                    color: context.outline,
                  ),
                ),
                detailCountBox(
                  context,
                  AppAssets.svg.medal,
                  totalMedalCount.toString(),
                ),
                SizedBox(
                  height: 46.h,
                  child: VerticalDivider(
                    thickness: 1,
                    width: 78.w,
                    color: context.outline,
                  ),
                ),
                detailCountBox(
                  context,
                  '${user.averageReceivedRating}',
                  AppStrings.rating,
                ),
              ],
            )
          ],
        ),
      );
    });
  }

  Widget secondaryDetailBox(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final user = ref.watch(athleteCreateProfileProvider).atheletedata;
      return Container(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
        decoration: G.cardDecoration1(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // aboutDetailRow(
            //   context,
            //   label: AppStrings.school,
            //   value: '${user!.athleteInfo!.schoolName}',
            // ),
            24.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.age,
              value: '${user!.age} Years Old',
            ),
            24.h.verticalSpace,
            aboutDetailRow(
              context,
              label: 'Experience',
              value: '${user.athleteInfo!.experience}',
            ),
            24.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.sport,
              value: '${user.athleteInfo!.sportSubCategory!.name}',
            ),
            24.h.verticalSpace,
            if (user.athleteInfo!.university != null) ...[
              aboutDetailRow(
                context,
                label: AppStrings.universityName,
                value: '${user.athleteInfo!.university!.name}',
              ),
            ],

            24.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.zoomId,
              value: '${user.zoomId ?? 'None'}',
            ),
            24.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.position,
              value: '${user.athleteInfo!.position}',
            ),
            24.h.verticalSpace,
            user.athleteInfo!.instagramFollowersCount == null
                ? socialMediaBar(context, 0)
                : socialMediaBar(
                    context, user.athleteInfo!.instagramFollowersCount),
            24.h.verticalSpace,
            ...aboutDetailColumn(
              context,
              label: AppStrings.biography,
              value: '${user.athleteInfo!.bio ?? ''}',
            ),
          ],
        ),
      );
    });
  }

  Widget detailCountBox(BuildContext context, String icon, label) {
    return Column(
      children: [
        SizedBox(
          // height: 24,
          child: label == AppStrings.rating
              ? Text(
                  icon,
                  style: context.headlineSmall.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                )
              : SvgPicture.asset(
                  icon,
                  height: 24,
                  width: 24,
                ),
        ),
        7.5.h.verticalSpace,
        Text(
          label,
          style: context.labelSmall.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget socialMediaBar(BuildContext context, count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Social Media Followers:',
          style: context.titleMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        // 12.w.horizontalSpace,
        // SvgPicture.asset(AppAssets.svg.facbookIcon),
        // 7.w.horizontalSpace,
        // Text(
        //   '2.3k',
        //   style: context.titleMedium?.copyWith(
        //     color: context.outline,
        //   ),
        // ),
        12.w.horizontalSpace,
        SvgPicture.asset(AppAssets.svg.instagramIcon),
        7.w.horizontalSpace,
        Text(
          '${count}',
          style: context.titleMedium.copyWith(
            color: context.outline,
          ),
        ),
      ],
    );
  }

  Widget aboutDetailRow(BuildContext context, {required String label, value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: context.titleMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        12.w.horizontalSpace,
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 200.w),
          child: Text(
            overflow: TextOverflow.ellipsis,
            value,
            style: context.titleMedium.copyWith(
              color: context.outline,
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> aboutDetailColumn(BuildContext context,
      {required String label, value}) {
    return [
      Text(
        '$label:',
        style: context.titleMedium.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      10.h.horizontalSpace,
      Text(
        value,
        style: context.titleMedium.copyWith(
          color: context.outline,
        ),
      ),
    ];
  }
}
