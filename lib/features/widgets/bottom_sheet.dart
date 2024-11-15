// ignore_for_file: prefer_const_constructors, prefer_is_empty

import 'package:flutter/material.dart';
import 'package:highlight/features/athlete/athlete_home_fragment/provider/athlete_home_provider.dart';
import 'package:highlight/features/business/business_home_fragment/provder/business_home_provider.dart';
import 'package:highlight/features/business/business_home_fragment/view/search_universities_view.dart';
import 'package:highlight/resources/basic_export.dart';

import '../athlete/athlete_business_profile/view/athlete_search_business_view.dart';
import '../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../athlete/athlete_home_fragment/view/search_job_view.dart';
import '../business/business_create_job_fragment/provider/get_allsports_provider.dart';

class CustomBottomSheet {
  static dynamic athletejobOptionsSheet(BuildContext context, {jobid}) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Consumer(builder: (context, WidgetRef ref, child) {
          final JobProvider = ref.read(athleteHomeProviderNotifier.notifier);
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
                        onTap: () {
                          JobProvider.HideJob(context, jobid);
                        },
                        child: Row(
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
                          arguments: MyArguments(
                            data: jobid,
                          ),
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
                      // 19.h.verticalSpace,
                      // const Divider(
                      //   color: Color(0XFF9BA8BB),
                      // ),
                      // 16.h.verticalSpace,
                      // Row(
                      //   children: [
                      //     15.w.horizontalSpace,
                      //     SvgPicture.asset(AppAssets.svg.copy),
                      //     28.w.horizontalSpace,
                      //     Text(
                      //       AppStrings.copyLink,
                      //       style: context.titleLarge.copyWith(
                      //         fontWeight: FontWeight.w400,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                )
              ],
            ),
          );
        });
      },
    );
  }

  static dynamic businessjobOptionsSheet(BuildContext context,
      {VoidCallback? onDelete, dynamic jobdata, dynamic isDarft}) {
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
                        arguments: MyArguments(
                            data: jobdata,
                            otherData: isDarft == false ? true : false),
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
                      onTap: onDelete,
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
    print('Helllooo');
    final TextEditingController dobController = TextEditingController();
    final TextEditingController dobformattedController =
        TextEditingController();

    final TextEditingController firsnameController = TextEditingController();
    final TextEditingController lastnameController = TextEditingController();
    final TextEditingController addressController = TextEditingController();
    final TextEditingController ssnController = TextEditingController();
    bool iseditable = false;
    return Consumer(builder: (context, WidgetRef ref, child) {
      final getAllJobs = ref.watch(athleteHomeProviderNotifier.notifier);
      final taxProvider = ref.watch(taxFutureProvider);
      return Expanded(
          child: taxProvider.when(
        loading: () => Center(child: Utils.spinkit),
        error: (error, stackTrace) => Center(
          child: Text('Error $error'),
        ),
        data: (data) {
          firsnameController.text =
              data['userTaxVerification']['firstName'] ?? '';
          lastnameController.text =
              data['userTaxVerification']['lastName'] ?? '';
          dobController.text = HelperFuctions.getFormattedDate(
              DateTime.parse(data['userTaxVerification']['dateOfBirth']));
          dobformattedController.text =
              "${DateTime.parse(data['userTaxVerification']['dateOfBirth']).toIso8601String()}Z";
          addressController.text = data['userTaxVerification']['address'] ?? '';
          ssnController.text = data['userTaxVerification']['SSN'] ?? '';

          print('data ${data['userTaxVerification']}');

          if (data['userTaxVerification'] != null) {
            iseditable = true;
          }

          return ListView(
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
                controller: firsnameController,
                label: AppStrings.legalfirstName,
                hint: AppStrings.enterLegalFirstName,
              ),
              20.h.verticalSpace,
              AuthTextField(
                controller: lastnameController,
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
                  await HelperFuctions.selectDate(context,
                          initialDate: DateTime.now())
                      .then((value) {
                    if (value != null) {
                      G.Log(value.toIso8601String());
                      dobController.text =
                          HelperFuctions.getFormattedDate(value);
                      dobformattedController.text =
                          "${value.toIso8601String()}Z";
                      G.Log('select Dob  $value');
                    }
                  });
                },
              ),
              20.h.verticalSpace,
              AuthTextField(
                controller: addressController,
                label: AppStrings.address,
                hint: AppStrings.enterAddress,
              ),
              20.h.verticalSpace,
              AuthTextField(
                controller: ssnController,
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
              if (iseditable == true)
                ...[]
              else ...[
                CustomTextButton(
                  onTap: () {
                    if (firsnameController.text.isEmpty) {
                    } else if (lastnameController.text.isEmpty) {
                    } else if (lastnameController.text.isEmpty) {
                    } else if (lastnameController.text.isEmpty) {
                    } else if (lastnameController.text.isEmpty) {}

                    var data = {
                      'firstName': firsnameController.text,
                      'lastName': lastnameController.text,
                      'dateOfBirth': dobformattedController.text,
                      'address': addressController.text,
                      'SSN': ssnController.text
                    };

                    getAllJobs.UploadTaxData(context, data);
                  },
                  text: AppStrings.submit,
                  bgColor: context.primary,
                ),
              ],
              200.h.verticalSpace,
            ],
          );
        },
      ));
    });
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
                        options: AppStrings.dummySports,
                        value: athleteHomeProvider.filterSports,
                        onTap: (val) =>
                            controller.setSportFilter(sport: val['name']),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.jobType,
                        options: AppStrings.jobTypes,
                        value: athleteHomeProvider.filterJobType,
                        onTap: (val) =>
                            controller.setJobTypeFilter(jobType: val['name']),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.datePosted,
                        options: AppStrings.datePosteds,
                        value: athleteHomeProvider.filterDuration,
                        isMultiple: false,
                        onTap: (val) => controller.setDurationFilter(
                            duration: val['name'], value: val['value']),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.minimumCompensation,
                        options: AppStrings.minimumCompensations,
                        value: athleteHomeProvider.filterCompensation,
                        isMultiple: false,
                        onTap: (val) => controller.setCompensationFilter(
                            compensation: val['name']),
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
                    onTap: () {
                      //  Navigator.pop(context);
                      controller.validation(context);
                    },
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
    final List athleticsCategories = [
      {
        'name': 'New',
      },
      {
        'name': 'Popular',
      },
      {
        'name': 'Regional',
      },
      {
        'name': 'University Athletes',
      }
    ];

    return showModalBottomSheet(
      context: context,
      scrollControlDisabledMaxHeightRatio: 872.h,
      builder: (BuildContext context) {
        return Consumer(builder: (_, ref, c) {
          final provider = ref.watch(businessHomeProvider);
          final controller = ref.read(businessHomeProvider.notifier);
          final getAllJobs = ref.watch(getAllSportsProvider);
          final athleteProfileProvider =
              ref.watch(athleteCreateProfileProvider);
          final athleteProfileController =
              ref.read(athleteCreateProfileProvider.notifier);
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
                          onTap: () {
                            Navigator.pop(context);
                            athleteProfileController.clearList();
                          },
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
                        options: athleticsCategories,
                        isMultiple: false,
                        value: provider.filterCategory,
                        onTap: (val) => controller.setCategory(val['name']),
                      ),
                      30.h.verticalSpace,
                      if (getAllJobs.loading) ...[
                        Center(
                          child: Utils.spinkit,
                        )
                      ] else ...[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: CustomBottomSheet.selectableTagBox(context,
                              title: AppStrings.sport,
                              options: getAllJobs.allSport,
                              value: provider.filterSports, onTap: (p0) {
                            controller.updateSportTag(
                              p0['name'],
                              p0['id'].toString(),
                            );
                          }),
                        )
                      ],
                      // ...selectableTagBox(
                      //   context,
                      //   title: AppStrings.sport,
                      //   options: AppStrings.dummySports,
                      //   value: provider.filterSports,
                      //   onTap: (val) =>
                      //       controller.setSportFilter(sport: val['name']),
                      // ),
                      // 30.h.verticalSpace,
                      // InkWell(
                      //   onTap: () {
                      //     Navigator.push(
                      //         context,
                      //         MaterialPageRoute(
                      //             builder: (context) =>
                      //                 FilterUniversitiesView()));
                      //   },
                      //   child: Text(
                      //     'University Athletes',
                      //     style: context.labelLarge.copyWith(
                      //       fontWeight: FontWeight.w900,
                      //     ),
                      //   ),
                      // ),
                      // 10.verticalSpace,
                      // InkWell(
                      //   onTap: () {
                      //     showDialog(
                      //       context: context,
                      //       builder: (context) {
                      //         return Consumer(
                      //           // Use Consumer to watch the provider
                      //           builder: (context, ref, _) {
                      //             final athleteProfileProvider =
                      //                 ref.watch(athleteCreateProfileProvider);

                      //             return AlertDialog(
                      //               title: TextFormField(
                      //                 style:
                      //                     const TextStyle(color: Colors.black),
                      //                 decoration: const InputDecoration(
                      //                   labelText: 'Search',
                      //                   prefixIcon: Icon(
                      //                     Icons.search,
                      //                     color: Colors.black,
                      //                   ),
                      //                 ),
                      //                 onChanged: (value) {
                      //                   if (value.isNotEmpty) {
                      //                     athleteProfileController
                      //                         .selectUniversity(value);
                      //                   }
                      //                 },
                      //               ),
                      //               content: SizedBox(
                      //                 height: 300,
                      //                 width: 300,
                      //                 child: ListView.builder(
                      //                   itemCount: athleteProfileProvider
                      //                       .filteredUniversityData.length,
                      //                   shrinkWrap: true,
                      //                   itemBuilder: (context, index) {
                      //                     return ListTile(
                      //                       title: Text(
                      //                         athleteProfileProvider
                      //                                 .filteredUniversityData[
                      //                             index]['name'],
                      //                         style: const TextStyle(
                      //                             color: Colors.black),
                      //                       ),
                      //                       onTap: () {
                      //                         athleteProfileController
                      //                             .selectedUniversities(
                      //                                 athleteProfileProvider
                      //                                         .filteredUniversityData[
                      //                                     index]);
                      //                         Navigator.pop(
                      //                             context,
                      //                             athleteProfileProvider
                      //                                     .filteredUniversityData[
                      //                                 index]);
                      //                       },
                      //                     );
                      //                   },
                      //                 ),
                      //               ),
                      //             );
                      //           },
                      //         );
                      //       },
                      //     );
                      //   },
                      //   child: AuthDropdown(
                      //     options: athleteProfileProvider.allUniversitiesNames,

                      //     hint: 'Select university',
                      //     selectedOption:
                      //         athleteProfileProvider.selectedUniversity,
                      //     // onChanged: (val) => athleteProfileController.setSport(val),
                      //     validation: (v) {
                      //       if (v == null || v.isEmpty) {
                      //         return 'Please Select University';
                      //       }
                      //       return null;
                      //     },
                      //   ),
                      // ),
                      // if (athleteProfileProvider.selectedUniversities.length >
                      //     0) ...[
                      //   10.verticalSpace,
                      //   SizedBox(
                      //     height: 50,
                      //     child: ListView.builder(
                      //         scrollDirection: Axis.horizontal,
                      //         physics: ScrollPhysics(),
                      //         shrinkWrap: true,
                      //         itemCount: athleteProfileProvider
                      //             .selectedUniversities.length,
                      //         padding: EdgeInsets.symmetric(
                      //             vertical: 0, horizontal: 0),
                      //         itemBuilder: (context, index) {
                      //           return Padding(
                      //             padding: const EdgeInsets.all(3.5),
                      //             child: Container(
                      //               decoration: BoxDecoration(
                      //                 color: Color(0XFFF6530F),
                      //                 borderRadius:
                      //                     BorderRadius.all(Radius.circular(10)),
                      //               ),
                      //               child: Padding(
                      //                 padding: const EdgeInsets.all(8.0),
                      //                 child: Row(
                      //                   children: [
                      //                     Text(
                      //                       '${athleteProfileProvider.selectedUniversities[index]['name']}',
                      //                       style: TextStyle(
                      //                           color: Colors.white,
                      //                           fontSize: 13),
                      //                     ),
                      //                     10.horizontalSpace,
                      //                     InkWell(
                      //                         onTap: () {
                      //                           athleteProfileController
                      //                               .selectedUniversities(
                      //                                   athleteProfileProvider
                      //                                           .selectedUniversities[
                      //                                       index]);
                      //                           // setState(() {
                      //                           //   widget.TagList.removeAt(index);
                      //                           // });
                      //                         },
                      //                         child: Icon(
                      //                           Icons.cancel,
                      //                           color: Colors.white,
                      //                         ))
                      //                   ],
                      //                 ),
                      //               ),
                      //             ),
                      //           );
                      //         }),
                      //   ),
                      // ],

                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.rating,
                        options: AppStrings.dummyRatings,
                        value: provider.filterRating,
                        isMultiple: false,
                        onTap: (val) => controller.setRating(val['name']),
                      ),
                      30.h.verticalSpace,
                      ...selectableTagBox(
                        context,
                        title: AppStrings.followers,
                        options: AppStrings.filterFollower,
                        value: provider.filterFollowers,
                        isMultiple: false,
                        onTap: (val) =>
                            controller.setFollowers(val['name'], val['value']),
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
                    onTap: () {
                      controller.validation(context);
                    },
                    //onApply ?? () => Navigator.pop(context),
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
                  ? value == options[i]['name']
                  : value.contains(options[i]['name']);
          return InkWell(
            onTap: () {
              onTap(options[i]);

              if (isMultiple) {
                // value.add(options[i]['name']);
              }
            },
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
                options[i]['name'].toString(),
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

  // static List<Widget> multipleselectableTagBox(
  //   BuildContext context, {
  //   required String title,
  //   required List<dynamic> options,
  //   required List<dynamic> value,
  //   required void Function(dynamic) onTap,
  //   bool isMultiple = true,
  // }) {
  //   return [
  //     Text(
  //       title,
  //       style: Theme.of(context).textTheme.headline6!.copyWith(
  //             fontWeight: FontWeight.w900,
  //           ),
  //     ),
  //     SizedBox(height: 16),
  //     Wrap(
  //       spacing: 16,
  //       runSpacing: 16,
  //       children: List.generate(options.length, (i) {
  //         final bool isSelected = value.contains(options[i]['name']);
  //         return InkWell(
  //           onTap: () {
  //             if (isSelected) {
  //               value.remove(options[i]['name']);
  //             } else {
  //               value.add(options[i]['name']);
  //             }
  //             onTap(value); // Notify the change
  //           },
  //           child: Container(
  //             padding: EdgeInsets.symmetric(
  //               vertical: 10,
  //               horizontal: 12,
  //             ),
  //             decoration: BoxDecoration(
  //               color: isSelected
  //                   ? Theme.of(context).colorScheme.secondary
  //                   : Theme.of(context).colorScheme.onSecondary,
  //               border: Border.all(
  //                 color: Theme.of(context).colorScheme.secondary,
  //               ),
  //               borderRadius: BorderRadius.circular(7),
  //             ),
  //             child: Text(
  //               options[i]['name'].toString(),
  //               style: Theme.of(context).textTheme.bodyText2!.copyWith(
  //                     color: isSelected
  //                         ? Theme.of(context).colorScheme.onSecondary
  //                         : Theme.of(context).colorScheme.secondary,
  //                   ),
  //             ),
  //           ),
  //         );
  //       }),
  //     ),
  //   ];
  // }
}
