import 'package:highlight/resources/basic_export.dart';

class JobApplyView extends StatelessWidget {
  final JobModel job;

  const JobApplyView({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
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
            style: textStyles.titleLarge?.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
          20.h.verticalSpace,
          Container(
            padding: const EdgeInsets.all(20),
            decoration: G.cardDecoration1(colors),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomImages.userAvatar(
                      context,
                      height: 72.h,
                      width: 72.w,
                      borderLinearWidth: 4,
                      borderWhiteWidth: 2,
                    ),
                    12.w.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Jhon Smith',
                          style: textStyles.labelLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        3.h.verticalSpace,
                        Text(
                          'Athletics',
                          style: textStyles.bodySmall?.copyWith(
                            color: colors.secondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        3.h.verticalSpace,
                        Text(
                          '23, Male, New York, USA',
                          style: textStyles.bodySmall?.copyWith(
                            color: colors.outline,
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
                      AppStrings.football,
                    ),
                    SizedBox(
                      height: 46.h,
                      child: VerticalDivider(
                        thickness: 1,
                        width: 78.w,
                        color: colors.outline,
                      ),
                    ),
                    detailCountBox(
                      context,
                      AppAssets.svg.medal,
                      AppStrings.position,
                    ),
                    SizedBox(
                      height: 46.h,
                      child: VerticalDivider(
                        thickness: 1,
                        width: 78.w,
                        color: colors.outline,
                      ),
                    ),
                    detailCountBox(
                      context,
                      '4.5',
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
            decoration: G.cardDecoration1(colors),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.biography,
                  style: textStyles.labelLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                15.h.verticalSpace,
                Text(
                  job.description,
                  style: textStyles.bodySmall?.copyWith(
                    color: colors.outline,
                  ),
                ),
                20.h.verticalSpace,
                Divider(
                  color: colors.outline,
                  height: 1,
                ),
                13.h.verticalSpace,
                detailRow(
                  context,
                  AppStrings.school,
                  'Lorem ipsum dolor',
                ),
                18.h.verticalSpace,
                detailRow(
                  context,
                  AppStrings.sport,
                  'Lorem ipsum dolor',
                ),
                18.h.verticalSpace,
                detailRow(
                  context,
                  AppStrings.year,
                  'Lorem ipsum dolor',
                ),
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
          onTap: () {
            CustomDialog.successDialog(
              context,
              onTap: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              buttonText: AppStrings.goBack,
              subTitle: AppStrings.jobApplicationSubmitted,
            );
          },
          text: AppStrings.submit,
        ),
      ),
    );
  }

  Widget detailRow(BuildContext context, String label, val) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label:     ',
            style: textStyles.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: val,
            style: textStyles.titleMedium?.copyWith(
              color: colors.outline,
            ),
          ),
        ],
      ),
    );
  }

  Widget detailCountBox(context, String icon, label) {
    return Column(
      children: [
        SizedBox(
          height: 24,
          child: label == AppStrings.rating
              ? Text(
                  icon,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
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
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }


}
