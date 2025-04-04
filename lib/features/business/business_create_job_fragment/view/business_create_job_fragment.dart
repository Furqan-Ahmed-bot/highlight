// ignore_for_file: unused_local_variable, prefer_const_constructors, non_constant_identifier_names, no_leading_underscores_for_local_identifiers, prefer_is_empty

import 'dart:io';

import 'package:highlight/features/business/business_create_job_fragment/provider/business_job_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../../business_profile/provider/business_profile_provider.dart';
import '../../business_wallet/provider/add_funds_provider.dart';
import '../provider/get_allsports_provider.dart';

class BusinessCreateJobFragment extends ConsumerStatefulWidget {
  const BusinessCreateJobFragment({super.key});

  @override
  ConsumerState<BusinessCreateJobFragment> createState() => _BusinessCreateJobFragmentState();
}

class _BusinessCreateJobFragmentState extends ConsumerState<BusinessCreateJobFragment> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(businessJobProvider.notifier).initCreateState();
      ref.read(getAllSportsProvider.notifier).getAllsports();
      ref.read(addFundProvider.notifier).getfunds();
      ref.read(athleteCreateProfileProvider.notifier).getAllUniversities();
      UniversitieName.clear();
      UniversityIds.clear();
    });
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController searchUniNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final createJobProvider = ref.watch(businessJobProvider).createJobState;
    final controller = ref.read(businessJobProvider.notifier);
    final getAllJobController = ref.read(getAllSportsProvider.notifier);
    final getAllJobs = ref.watch(getAllSportsProvider);
    final businessProvider = ref.read(businessProfileProvider.notifier);
    final businessprovider = ref.watch(businessProfileProvider);
    final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);
    final athleteProfileController = ref.read(athleteCreateProfileProvider.notifier);
    final user = ref.watch(businessProfileProvider).user;

    bool _isChecked = true;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (!didPop) {
          // CustomDialog.backWithoutSaveDialog(context);
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.createJob,
          onLeadingTap: () {
            // CustomDialog.backWithoutSaveDialog(context);
            Navigator.pop(context);
          },
          action: IconButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteName.businessDraftJobs);
            },
            icon: SvgPicture.asset(
              AppAssets.svg.savedBlueFilled,
            ),
          ),
        ),
        body: Form(
          key: formKey,
          child: ListView(
            padding: 24.0.horizontalPad(),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Note:  Athlete Will Be Paid When Job is Marked as Completed by Business',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
              30.h.verticalSpace,
              AuthTextField(
                controller: createJobProvider?.titleController,
                label: AppStrings.jobTitle,
                hint: AppStrings.enterJobTitle,
                validation: (val) {
                  if (val == null || val.isEmpty) {
                    return AppStrings.pleaseEnter(AppStrings.jobTitle);
                  }
                  return null;
                },
              ),
              16.h.verticalSpace,
              AuthTextField(
                controller: createJobProvider?.descriptionController,
                label: AppStrings.description,
                hint: AppStrings.writeDescription,
                minLine: 5,
                maxLine: 5,
                validation: (val) {
                  if (val == null || val.isEmpty) {
                    return AppStrings.pleaseEnter(AppStrings.description);
                  }
                  return null;
                },
              ),
              10.verticalSpace,
              Row(
                children: [
                  Transform.scale(
                    scale: 1.3,
                    child: Checkbox(
                      side: BorderSide(color: Color(0XFFF6530F)),
                      value: createJobProvider == null ? false : createJobProvider.isUniversityAthlete,
                      onChanged: (value) {
                        if (user!.userMetrics!.plan.isPremium == true) {
                          controller.setChecked(value ?? false);
                        } else {
                          CustomDialog.premiumSubscriptionAlert(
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
                                  RouteName.businessMySubscription,
                                );
                              },
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  Text(
                    'For All Universities',
                    style: TextStyle(fontSize: 16),
                  )
                ],
              ),
              10.verticalSpace,
              Row(
                children: [
                  Transform.scale(
                    scale: 1.3,
                    child: Checkbox(
                      side: BorderSide(color: Color(0XFFF6530F)),
                      value: createJobProvider == null ? false : createJobProvider.forSingleUniversity,
                      onChanged: (value) {
                        //controller.forSingleUniversity(true);
                        if (user!.userMetrics!.plan.isPremium == true) {
                          controller.forSingleUniversity(value ?? false);
                        } else {
                          CustomDialog.premiumSubscriptionAlert(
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
                                  RouteName.businessMySubscription,
                                );
                              },
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  Text(
                    'For a University',
                    style: TextStyle(fontSize: 16),
                  )
                ],
              ),
              if (createJobProvider!.forSingleUniversity == true) ...[
                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Consumer(
                          // Use Consumer to watch the provider
                          builder: (context, ref, _) {
                            final athleteProfileProvider = ref.watch(athleteCreateProfileProvider);

                            return AlertDialog(
                              backgroundColor: Colors.white,
                              title: TextFormField(
                                style: const TextStyle(color: Colors.black),
                                decoration: const InputDecoration(
                                  labelText: 'Search',
                                  prefixIcon: Icon(
                                    Icons.search,
                                    color: Colors.black,
                                  ),
                                ),
                                onChanged: (value) {
                                  if (value.isNotEmpty) {
                                    athleteProfileController.selectUniversity(value);
                                  }
                                },
                              ),
                              content: SizedBox(
                                height: 300,
                                width: 300,
                                child: ListView.builder(
                                  itemCount: athleteProfileProvider.filteredUniversityData.length,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    return ListTile(
                                      title: Text(
                                        athleteProfileProvider.filteredUniversityData[index]['name'],
                                        style: const TextStyle(color: Colors.black),
                                      ),
                                      onTap: () {
                                        athleteProfileController.selectSingleUniversity(athleteProfileProvider.filteredUniversityData[index]);
                                        Navigator.pop(context, athleteProfileProvider.filteredUniversityData[index]);
                                      },
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                  child: AuthDropdown(
                    options: athleteProfileProvider.allUniversitiesNames,

                    hint: 'Select university',
                    selectedOption: athleteProfileProvider.selectedUniversity,
                    // onChanged: (val) => athleteProfileController.setSport(val),
                    // validation: (v) {
                    //   if (v == null || v.isEmpty) {
                    //     return 'Please Select University';
                    //   }
                    //   return null;
                    // },
                  ),
                ),
                if (athleteProfileProvider.selectedUniversities.length > 0) ...[
                  10.verticalSpace,
                  SizedBox(
                    height: 50,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: ScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: athleteProfileProvider.selectedUniversities.length,
                        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 0),
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(3.5),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0XFFF6530F),
                                borderRadius: BorderRadius.all(Radius.circular(10)),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Text(
                                      '${athleteProfileProvider.selectedUniversities[index]['name']}',
                                      style: TextStyle(color: Colors.white, fontSize: 13),
                                    ),
                                    10.horizontalSpace,
                                    InkWell(
                                        onTap: () {
                                          athleteProfileController.removeSelectedUniversitites(athleteProfileProvider.selectedUniversities[index]);
                                        },
                                        child: Icon(
                                          Icons.cancel,
                                          color: Colors.white,
                                        ))
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                  ),
                ],
              ],

              // 16.h.verticalSpace,
              // AuthTextField(
              //   controller: createJobProvider?.qualificationController,
              //   label: AppStrings.requiredQualification,
              //   hint: '',
              //   validation: (val) {
              //     if (val == null || val.isEmpty) {
              //       return AppStrings.pleaseEnter(
              //           AppStrings.requiredQualification);
              //     }
              //     return null;
              //   },
              // ),
              16.h.verticalSpace,
              AuthTextField(
                type: TextInputType.number,
                controller: createJobProvider.salaryController,
                label: AppStrings.salary,
                hint: '\$25 (Minimum)',
                validation: (val) {
                  if (val == null || val.isEmpty) {
                    return AppStrings.pleaseEnter(AppStrings.salary);
                  }

                  return null;
                },
              ),
              30.h.verticalSpace,
              Text(
                AppStrings.requiredTags,
                style: context.labelLarge.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              18.h.verticalSpace,
              if (getAllJobs.loading) ...[
                Center(
                  child: Utils.spinkit,
                )
              ] else ...[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: CustomBottomSheet.selectableTagBox(context,
                      title: AppStrings.sport, options: getAllJobs.allSport, isMultiple: true, value: createJobProvider?.sportTag, onTap: (p0) {
                    controller.updateSportTag(p0['name'], p0['id'].toString());
                  }),
                )
              ],
              30.h.verticalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: CustomBottomSheet.selectableTagBox(
                  context,
                  title: AppStrings.jobType,
                  options: AppStrings.jobTypes,
                  isMultiple: true,
                  value: createJobProvider?.jobTypeTag,
                  onTap: (p0) => controller.updateJobTypeTag(p0['name'], p0['value']),
                ),
              ),
              30.h.verticalSpace,
              CustomCard.uploadFileWithDottedBorder(
                context,
                file: createJobProvider?.image,
                title: AppStrings.uploadImage,
                onTap: () => HelperFuctions.pickImage().then(
                  // (value) => G.Log(value),
                  (value) => controller.updateImage(value),
                ),
              )
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(
            left: 0.055.sw,
            right: 0.055.sw,
            bottom: 0.035.sh,
            top: 0.016.sh,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomTextButton(
                onTap: () {
                  if (formKey.currentState?.validate() ?? false) {
                    controller.validation(context, is_draft: true);
                  }
                },
                fixedSize: Size(
                  182.w,
                  52.h,
                ),
                text: AppStrings.saveDraft,
                bgColor: context.onPrimary,
                bdColor: context.primary,
                shadowColor: context.surface.withOpacity(0.1),
              ),
              CustomTextButton(
                onTap: () {
                  if (formKey.currentState?.validate() ?? false) {
                    if (G.widthdrawbalance < int.parse(createJobProvider!.salaryController.text)) {
                      CustomDialog.businessFundsAlert(
                        context,
                        onCancel: () => Navigator.pop(context),
                        onConfirm: () => Navigator.popAndPushNamed(
                          context,
                          RouteName.businessAddFund,
                        ),
                      );
                    } else {
                      if (user!.userMetrics!.remainingMonthlyPosts < 1) {
                        Utils.warningBar(context: context, message: 'Job Post Limit Reached');
                      } else {
                        controller.validation(context, is_draft: false);
                      }
                    }
                  }
                },
                fixedSize: Size(
                  182.w,
                  52.h,
                ),
                text: AppStrings.postJob,
                bgColor: context.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
