// ignore_for_file: unused_local_variable, prefer_const_constructors

import 'dart:io';

import 'package:highlight/features/business/business_create_job_fragment/provider/business_job_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../business_wallet/provider/add_funds_provider.dart';
import '../provider/get_allsports_provider.dart';

class BusinessCreateJobFragment extends ConsumerStatefulWidget {
  const BusinessCreateJobFragment({super.key});

  @override
  ConsumerState<BusinessCreateJobFragment> createState() =>
      _BusinessCreateJobFragmentState();
}

class _BusinessCreateJobFragmentState
    extends ConsumerState<BusinessCreateJobFragment> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(businessJobProvider.notifier).initCreateState();
      ref.read(getAllSportsProvider.notifier).getAllsports();
      ref.read(addFundProvider.notifier).getfunds();
    });
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final createJobProvider = ref.watch(businessJobProvider).createJobState;
    final controller = ref.read(businessJobProvider.notifier);
    final getAllJobController = ref.read(getAllSportsProvider.notifier);
    final getAllJobs = ref.watch(getAllSportsProvider);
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
                      value: createJobProvider == null
                          ? false
                          : createJobProvider.isUniversityAthlete,
                      onChanged: (value) {
                        controller.setChecked(value ?? false);
                      },
                    ),
                  ),
                  Text(
                    'For University Athletes',
                    style: TextStyle(fontSize: 16),
                  )
                ],
              ),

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
                controller: createJobProvider?.salaryController,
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
                      title: AppStrings.sport,
                      options: getAllJobs.allSport,
                      isMultiple: true,
                      value: createJobProvider?.sportTag, onTap: (p0) {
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
                  onTap: (p0) =>
                      controller.updateJobTypeTag(p0['name'], p0['value']),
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
                    if (G.widthdrawbalance <
                        int.parse(createJobProvider!.salaryController.text)) {
                      CustomDialog.businessFundsAlert(
                        context,
                        onCancel: () => Navigator.pop(context),
                        onConfirm: () => Navigator.popAndPushNamed(
                          context,
                          RouteName.businessAddFund,
                        ),
                      );
                    } else {
                      controller.validation(context, is_draft: true);
                    }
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
                    if (G.widthdrawbalance <
                        int.parse(createJobProvider!.salaryController.text)) {
                      CustomDialog.businessFundsAlert(
                        context,
                        onCancel: () => Navigator.pop(context),
                        onConfirm: () => Navigator.popAndPushNamed(
                          context,
                          RouteName.businessAddFund,
                        ),
                      );
                    } else {
                      controller.validation(context);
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
