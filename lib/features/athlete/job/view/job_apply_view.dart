// ignore_for_file: unnecessary_string_interpolations

import 'package:highlight/resources/basic_export.dart';

import '../../athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../../athlete_home_fragment/provider/athlete_home_provider.dart';

class JobApplyView extends StatelessWidget {
  final job;
  final jobstatus;

  const JobApplyView({super.key, this.job, this.jobstatus});

  @override
  Widget build(BuildContext context) {
    print(jobstatus);
    return Consumer(builder: (context, WidgetRef ref, child) {
      final getAllJobs = ref.watch(athleteHomeProviderNotifier.notifier);
      final loading = ref.watch(athleteHomeProviderNotifier);
      final user = ref.watch(athleteCreateProfileProvider).atheletedata;

      return Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.apply,
        ),
        body: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: 0.055.sw,
            vertical: 0.032.sh,
          ),
          children: [
            Text(
              AppStrings.reviewYourProfileBeforeSubmission,
              style: context.titleLarge.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
            20.h.verticalSpace,
            Container(
              padding: const EdgeInsets.all(20),
              decoration: G.cardDecoration1(context),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 60,
                        width: 60,
                        child: ClipOval(
                          child: Image.network(user!.profilePicture.toString()),
                        ),
                      ),
                      12.w.horizontalSpace,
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
                        '${user.athleteInfo!.sport!.name}',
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
                        '${user.athleteInfo!.position}',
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
            ),
            20.h.verticalSpace,
            Container(
              padding: const EdgeInsets.all(20),
              decoration: G.cardDecoration1(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.biography,
                    style: context.labelLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  15.h.verticalSpace,
                  Text(
                    user.athleteInfo!.bio.toString(),
                    style: context.bodySmall.copyWith(
                      color: context.outline,
                    ),
                  ),
                  20.h.verticalSpace,
                  Divider(
                    color: context.outline,
                    height: 1,
                  ),
                  13.h.verticalSpace,
                  detailRow(
                    context,
                    AppStrings.school,
                    '${user.athleteInfo!.schoolName ?? 'None'}',
                  ),
                  18.h.verticalSpace,
                  detailRow(
                    context,
                    AppStrings.sport,
                    '${user.athleteInfo!.sport!.name}',
                  ),
                  // 18.h.verticalSpace,
                  // detailRow(
                  //   context,
                  //   AppStrings.year,
                  //   'Lorem ipsum dolor',
                  // ),
                ],
              ),
            )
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
            loader: loading.loading ? true : false,
            onTap: () {
              getAllJobs.ApplyForJob(context, job);
            },
            text: AppStrings.submit,
          ),
        ),
      );
    });
  }

  Widget detailRow(BuildContext context, String label, val) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label:     ',
            style: context.titleMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: val,
            style: context.titleMedium.copyWith(
              color: context.outline,
            ),
          ),
        ],
      ),
    );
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
                    fontWeight: FontWeight.w500,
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
}
