import 'package:highlight/resources/basic_export.dart';

class CustomBottomSheet {
  static dynamic jobOptionsSheet(context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          width: 1.sw,
          height: 270.h,
          decoration: BoxDecoration(
            color: colors.onPrimary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30.r),
              topRight: Radius.circular(15.r),
            ),
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 53.h,
                    width: 63.w,
                    decoration: BoxDecoration(
                        color: colors.onPrimary,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(15.r),
                          bottomLeft: Radius.circular(30.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: colors.tertiary.withOpacity(0.1),
                            offset: const Offset(-2, 2),
                            blurRadius: 15,
                          )
                        ]),
                    child: Icon(
                      Icons.close,
                      size: 30.sp,
                      color: const Color(0XFF002461),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                ),
                child: Column(
                  children: [
                    19.h.verticalSpace,
                    Row(
                      children: [
                        15.w.horizontalSpace,
                        SvgPicture.asset(AppAssets.svg.eyeOff),
                        28.w.horizontalSpace,
                        Text(
                          AppStrings.hideJob,
                          style: textStyles.titleLarge?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    19.h.verticalSpace,
                    const Divider(
                      color: Color(0XFF9BA8BB),
                    ),
                    16.h.verticalSpace,
                    InkWell(
                      onTap: () => Navigator.pushNamed(
                        context,
                        RouteName.reportJob,
                      ),
                      child: Row(
                        children: [
                          15.w.horizontalSpace,
                          SvgPicture.asset(AppAssets.svg.report),
                          28.w.horizontalSpace,
                          Text(
                            AppStrings.reportJob,
                            style: textStyles.titleLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    19.h.verticalSpace,
                    const Divider(
                      color: Color(0XFF9BA8BB),
                    ),
                    16.h.verticalSpace,
                    Row(
                      children: [
                        15.w.horizontalSpace,
                        SvgPicture.asset(AppAssets.svg.copy),
                        28.w.horizontalSpace,
                        Text(
                          AppStrings.copyLink,
                          style: textStyles.titleLarge?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  static dynamic filterSheet(context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return showModalBottomSheet(
      context: context,
      scrollControlDisabledMaxHeightRatio: 872.h,
      builder: (context) {
        return Consumer(builder: (_, ref, c) {
          final athleteHomeProvider = ref.watch(athleteHomeProviderNotifier);
          final controller = ref.read(athleteHomeProviderNotifier.notifier);

          return Container(
            width: 1.sw,
            height: 872.h,
            decoration: BoxDecoration(
              color: colors.onPrimary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30.r),
                topRight: Radius.circular(15.r),
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 53.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        height: 53.h,
                        width: 63.w,
                      ),
                      Text(
                        'Filters',
                        style: textStyles.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            height: 53.h,
                            width: 63.w,
                            decoration: BoxDecoration(
                                color: colors.onPrimary,
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(15.r),
                                  bottomLeft: Radius.circular(25.r),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: colors.tertiary.withOpacity(0.1),
                                    offset: const Offset(-2, 2),
                                    blurRadius: 15,
                                  )
                                ]),
                            child: Icon(
                              Icons.close,
                              size: 30.sp,
                              color: const Color(0XFF002461),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                40.h.verticalSpace,
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.symmetric(horizontal: 0.055.sw),
                    children: [
                      ...selectableTagBox(
                        context,
                        title: AppStrings.sport,
                        options: AppStrings.sports,
                        value: athleteHomeProvider.filterSports,
                        onTap: (val) => controller.setSportFilter(sport: val),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.jobType,
                        options: AppStrings.jobTypes,
                        value: athleteHomeProvider.filterJobTypes,
                        onTap: (val) =>
                            controller.setJobTypeFilter(jobType: val),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.datePosted,
                        options: AppStrings.datePosteds,
                        value: athleteHomeProvider.filterDuration,
                        isMultiple: false,
                        onTap: (val) =>
                            controller.setDurationFilter(duration: val),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.minimumCompensation,
                        options: AppStrings.minimumCompensations,
                        value: athleteHomeProvider.filterCompensation,
                        isMultiple: false,
                        onTap: (val) =>
                            controller.setCompensationFilter(compensation: val),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 104.h,
                  width: 1.sw,
                  padding: EdgeInsets.only(
                      top: 18.h, bottom: 34.h, left: 0.055.sw, right: 0.055.sw),
                  child: CustomTextButton(
                    onTap: () => Navigator.pop(context),
                    text: AppStrings.apply,
                    bgColor: colors.primary,
                  ),
                )
              ],
            ),
          ); 
        });
      },
    );
  }

  static List<Widget> selectableTagBox(
    context, {
    required title,
    required List<String> options,
    required dynamic value,
    required void Function(String) onTap,
    bool isMultiple = true,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return [
      Text(
        title,
        style: textStyles.labelLarge?.copyWith(
          fontWeight: FontWeight.w900,
        ),
      ),
      16.h.verticalSpace,
      Wrap(
        spacing: 16.w,
        runSpacing: 16.h,
        children: List.generate(options.length, (i) {
          final bool isSelected =
              !isMultiple ? value == options[i] : value.contains(options[i]);
          return InkWell(
            onTap: () => onTap(options[i]),
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: 10.h,
                horizontal: 12.w,
              ),
              decoration: BoxDecoration(
                color: isSelected ? colors.secondary : colors.onSecondary,
                border: Border.all(
                  color: colors.secondary,
                ),
                borderRadius: BorderRadius.circular(7.r),
              ),
              child: Text(
                options[i],
                style: textStyles.bodySmall?.copyWith(
                  color: isSelected ? colors.onSecondary : colors.secondary,
                ),
              ),
            ),
          );
        }),
      ),
    ];
  }
}
