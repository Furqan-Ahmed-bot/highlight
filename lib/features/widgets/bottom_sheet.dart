import 'package:highlight/features/athlete/athlete_home_fragment/provider/athlete_home_provider.dart';
import 'package:highlight/features/business/business_home_fragment/provder/business_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class CustomBottomSheet {
  static dynamic athletejobOptionsSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: 1.sw,
          height: 270.h,
          decoration: BoxDecoration(
            color: context.onPrimary,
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
                        color: context.onPrimary,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(15.r),
                          bottomLeft: Radius.circular(30.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: context.tertiary.withOpacity(0.1),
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
                          style: context.titleLarge.copyWith(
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
                            style: context.titleLarge.copyWith(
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
                          style: context.titleLarge.copyWith(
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

  static dynamic businessjobOptionsSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: 1.sw,
          height: 270.h,
          decoration: BoxDecoration(
            color: context.onPrimary,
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
                        color: context.onPrimary,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(15.r),
                          bottomLeft: Radius.circular(30.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: context.tertiary.withOpacity(0.1),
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
                    InkWell(
                      onTap: () => Navigator.popAndPushNamed(
                        context,
                        RouteName.businessEditPostedJob,
                      ),
                      child: Row(
                        children: [
                          15.w.horizontalSpace,
                          SvgPicture.asset(AppAssets.svg.editProfile),
                          28.w.horizontalSpace,
                          Text(
                            AppStrings.editJob,
                            style: context.titleLarge.copyWith(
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
                    InkWell(
                      onTap: () => CustomDialog.delete(
                        context,
                        onDelete: () => Navigator.popUntil(
                          context,
                          (route) => route.isFirst,
                        ),
                      ),
                      child: Row(
                        children: [
                          15.w.horizontalSpace,
                          SvgPicture.asset(AppAssets.svg.binRed),
                          28.w.horizontalSpace,
                          Text(
                            AppStrings.deleteJob,
                            style: context.titleLarge.copyWith(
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
                          style: context.titleLarge.copyWith(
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

  static dynamic taxVerification(BuildContext context) {
    final ValueNotifier<bool> showTaxForm = ValueNotifier(false);
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      constraints: BoxConstraints(
        minHeight: 460.h,
        maxHeight: 888.h,
      ),
      builder: (BuildContext context) {
        return ValueListenableBuilder(
          valueListenable: showTaxForm,
          builder: (_, showForm, c) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 1.sw,
              height: showForm ? 888.h : 460.h,
              decoration: BoxDecoration(
                color: context.onPrimary,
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
                            color: context.onPrimary,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(15.r),
                              bottomLeft: Radius.circular(30.r),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: context.tertiary.withOpacity(0.1),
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
                  showForm
                      ? buildTaxFormUI(context)
                      : buildTaxConfirmUI(
                          context,
                          onTap: () => showTaxForm.value = true,
                        ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static Widget buildTaxConfirmUI(
    BuildContext context, {
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: ListView(
        // crossAxisAlignment: CrossAxisAlignment.center,
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
        ),
        children: [
          Text(
            'Let’s quickly confirm your tax\ninfo',
            style: context.displayMedium.copyWith(
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          20.h.verticalSpace,
          Text(
            'Starting 2022.the IRS is requiring (and other payment services companies) to report earnings for anyone \nwho\nsells at least \$600 worth of goods or services in a calendar year.\n\nto meet this new IRS requirement, take a minute to confirm your info',
            style: context.titleMedium,
          ),
          21.h.verticalSpace,
          CustomTextButton(
            onTap: onTap,
            text: AppStrings.confirmYourTaxInfo,
            bgColor: context.primary,
          ),
          20.h.verticalSpace,
          Text(
            AppStrings.learnMore,
            style: context.titleMedium.copyWith(
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          // 35.h.verticalSpace,
        ],
      ),
    );
  }

  static Widget buildTaxFormUI(BuildContext context) {
    final TextEditingController dobController = TextEditingController();

    return Expanded(
      child: ListView(
        // crossAxisAlignment: CrossAxisAlignment.center,
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
        ),
        children: [
          Text(
            'Enter the info you use when\nfiling your taxes',
            style: context.displayMedium.copyWith(
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          40.h.verticalSpace,
          AuthTextField(
            label: AppStrings.legalfirstName,
            hint: AppStrings.enterLegalFirstName,
          ),
          20.h.verticalSpace,
          AuthTextField(
            label: AppStrings.legalLastName,
            hint: AppStrings.enterLegalLastName,
          ),
          20.h.verticalSpace,
          AuthTextField(
            hint: AppStrings.enterDOB,
            label: AppStrings.dobLabel,
            controller: dobController,
            icon: AppAssets.svg.calendarGrey,
            readOnly: true,
            initialValue: HelperFuctions.getFormattedDate(DateTime.now()),
            onTap: () async {
              await HelperFuctions.selectDate(context).then((value) {
                if (value != null) {
                  G.Log(value);
                  dobController.text = HelperFuctions.getFormattedDate(value);
                  G.Log('select Dob  $value');
                }
              });
            },
          ),
          20.h.verticalSpace,
          AuthTextField(
            label: AppStrings.address,
            hint: AppStrings.enterAddress,
            icon: AppAssets.svg.locationGrey,
          ),
          20.h.verticalSpace,
          AuthTextField(
            label: AppStrings.ssnAndItin,
            hint: AppStrings.enterSsnAndItin,
          ),
          20.h.verticalSpace,
          Text(
            'For any year you sell \$600 or more, we’ll share your\n earnings with the IRS and issue you a form 1099.k.',
            style: context.titleMedium,
          ),
          20.h.verticalSpace,
          Text(
            'What’s form 1099-K?',
            style: context.titleMedium.copyWith(
              color: context.secondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          75.h.verticalSpace,
          CustomTextButton(
            onTap: () => CustomDialog.successDialog(
              context,
              buttonText: AppStrings.goBack,
              subTitle: AppStrings.taxInfoSubmittedSubtitle,
              onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
            ),
            text: AppStrings.submit,
            bgColor: context.primary,
          ),
          200.h.verticalSpace,
        ],
      ),
    );
  }

  static dynamic filterSheetforAthlete(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      scrollControlDisabledMaxHeightRatio: 872.h,
      builder: (BuildContext context) {
        return Consumer(builder: (_, ref, c) {
          final athleteHomeProvider = ref.watch(athleteHomeProviderNotifier);
          final controller = ref.read(athleteHomeProviderNotifier.notifier);

          return Container(
            width: 1.sw,
            height: 872.h,
            decoration: BoxDecoration(
              color: context.onPrimary,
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
                        style: context.labelLarge.copyWith(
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
                                color: context.onPrimary,
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(15.r),
                                  bottomLeft: Radius.circular(25.r),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: context.tertiary.withOpacity(0.1),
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
                    bgColor: context.primary,
                  ),
                )
              ],
            ),
          );
        });
      },
    );
  }

  static dynamic filterSheetforBusiness(BuildContext context,
      {VoidCallback? onApply}) {
    return showModalBottomSheet(
      context: context,
      scrollControlDisabledMaxHeightRatio: 872.h,
      builder: (BuildContext context) {
        return Consumer(builder: (_, ref, c) {
          final provider = ref.watch(businessHomeProvider);
          final controller = ref.read(businessHomeProvider.notifier);

          return Container(
            width: 1.sw,
            height: 872.h,
            decoration: BoxDecoration(
              color: context.onPrimary,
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
                        style: context.labelLarge.copyWith(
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
                                color: context.onPrimary,
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(15.r),
                                  bottomLeft: Radius.circular(25.r),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: context.tertiary.withOpacity(0.1),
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
                        title: AppStrings.categories,
                        options: AppStrings.athleticsCategories,
                        isMultiple: false,
                        value: provider.filterCategory,
                        onTap: (val) => controller.setCategory(val),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.sport,
                        options: AppStrings.sports,
                        value: provider.filterSports,
                        onTap: (val) => controller.setSportFilter(sport: val),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.rating,
                        options: AppStrings.filterRating,
                        value: provider.filterRating,
                        isMultiple: false,
                        onTap: (val) => controller.setRating(val),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.followers,
                        options: AppStrings.filterFollower,
                        value: provider.filterFollowers,
                        isMultiple: false,
                        onTap: (val) => controller.setFollowers(val),
                      ),
                      30.h.verticalSpace,
                      Text(
                        AppStrings.distance,
                        style: context.labelLarge.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Theme(
                        data: ThemeData.light(useMaterial3: true),
                        child: SfSlider(
                          value: provider.filterDistance ?? 25,
                          min: 0,
                          max: 50,

                          labelPlacement: LabelPlacement.onTicks,
                          showLabels: true,
                          thumbIcon: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: context.onSecondary,
                            ),
                            padding: const EdgeInsets.all(1),
                            child: CircleAvatar(
                              backgroundColor: context.secondary,
                            ),
                          ),
                          inactiveColor: const Color(0xffA7C4D1),
                          activeColor: context.secondary,
                          showDividers: true,
                          enableTooltip: true,
                          shouldAlwaysShowTooltip: true,
                          tooltipTextFormatterCallback:
                              (actualValue, formattedText) {
                            return formattedText =
                                '${actualValue.toString().substring(0, 3)} miles';
                          },
                          // tooltipShape: const SfRectangularTooltipShape(),

                          overlayShape: const SfOverlayShape(),
                          onChanged: (v) => controller.setDistance(v),
                          // trackShape: SfTrackShape(),
                        ),
                      ),
                      30.h.verticalSpace,
                    ],
                  ),
                ),
                Container(
                  height: 104.h,
                  width: 1.sw,
                  padding: EdgeInsets.only(
                      top: 18.h, bottom: 34.h, left: 0.055.sw, right: 0.055.sw),
                  child: CustomTextButton(
                    onTap: onApply ?? () => Navigator.pop(context),
                    text: AppStrings.apply,
                    bgColor: context.primary,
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
    BuildContext context, {
    required title,
    required List<dynamic> options,
    required dynamic value,
    required void Function(dynamic) onTap,
    bool isMultiple = true,
  }) {
    return [
      Text(
        title,
        style: context.labelLarge.copyWith(
          fontWeight: FontWeight.w900,
        ),
      ),
      16.h.verticalSpace,
      Wrap(
        spacing: 16.w,
        runSpacing: 16.h,
        children: List.generate(options.length, (i) {
          final bool isSelected = value == null
              ? false
              : !isMultiple
                  ? value == options[i]
                  : value.contains(options[i]);
          return InkWell(
            onTap: () => onTap(options[i]),
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: 10.h,
                horizontal: 12.w,
              ),
              decoration: BoxDecoration(
                color: isSelected ? context.secondary : context.onSecondary,
                border: Border.all(
                  color: context.secondary,
                ),
                borderRadius: BorderRadius.circular(7.r),
              ),
              child: Text(
                options[i].toString(),
                style: context.bodySmall.copyWith(
                  color: isSelected ? context.onSecondary : context.secondary,
                ),
              ),
            ),
          );
        }),
      ),
    ];
  }
}
