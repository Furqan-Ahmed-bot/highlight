import 'package:highlight/resources/basic_export.dart';

class AthleteMyProfileView extends StatelessWidget {
  const AthleteMyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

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
        Text(
          AppStrings.photosVideos,
          style: textStyles.labelLarge?.copyWith(
            fontWeight: FontWeight.w900,
          ),
        ),
        16.h.verticalSpace,
        SizedBox(
          height: 0.3.sh,
          width: 1.sw,
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                mainAxisExtent: 117),
            itemCount: 6,
            itemBuilder: (_, i) {
              return Container(
                height: 117.h,
                width: 117.w,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(7.r),
                  image: DecorationImage(
                    image: AssetImage(AppAssets.images.athlete1),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget mainDetailBox(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: G.cardDecoration1(colors),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomImages.userAvatar(
                context,
                height: 72.h,
                width: 72.w,
                borderLinearWidth: 4,
                borderWhiteWidth: 2,
              ),
              15.w.horizontalSpace,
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
                  2.h.verticalSpace,
                  Text(
                    'john.sith@domai.com',
                    style: textStyles.bodySmall?.copyWith(
                      color: colors.outline,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  2.h.verticalSpace,
                  Text(
                    '+1 2345 67890',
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
    );
  }

  Widget secondaryDetailBox(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
      decoration: G.cardDecoration1(colors),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          aboutDetailRow(
            context,
            label: AppStrings.school,
            value: 'School Name ABC',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.age,
            value: '20 years old',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.years,
            value: 'Freshman',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.sport,
            value: 'Basketball',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.zoomId,
            value: '000-000-0000',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.position,
            value: '4.5',
          ),
          24.h.verticalSpace,
          socialMediaBar(context),
          24.h.verticalSpace,
          ...aboutDetailColumn(
            context,
            label: AppStrings.biography,
            value:
                'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form,The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form,',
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
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }

  Widget socialMediaBar(context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Social Media Followers:',
          style: textStyles.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        12.w.horizontalSpace,
        SvgPicture.asset(AppAssets.svg.facbookIcon),
        7.w.horizontalSpace,
        Text(
          '2.3k',
          style: textStyles.titleMedium?.copyWith(
            color: colors.outline,
          ),
        ),
        12.w.horizontalSpace,
        SvgPicture.asset(AppAssets.svg.instagramIcon),
        7.w.horizontalSpace,
        Text(
          '2.5k',
          style: textStyles.titleMedium?.copyWith(
            color: colors.outline,
          ),
        ),
      ],
    );
  }

  Widget aboutDetailRow(context, {required String label, value}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: textStyles.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        12.w.horizontalSpace,
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 256.w),
          child: Text(
            value,
            style: textStyles.titleMedium?.copyWith(
              color: colors.outline,
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> aboutDetailColumn(context, {required String label, value}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return [
      Text(
        '$label:',
        style: textStyles.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      10.h.horizontalSpace,
      Text(
        value,
        style: textStyles.titleMedium?.copyWith(
          color: colors.outline,
        ),
      ),
    ];
  }
}
