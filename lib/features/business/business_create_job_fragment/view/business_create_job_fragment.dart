import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class BusinessCreateJobFragment extends StatelessWidget {
  BusinessCreateJobFragment({super.key});

  final ValueNotifier<String?> jobSport = ValueNotifier(null);
  final ValueNotifier<String?> jobType = ValueNotifier(null);
  final ValueNotifier<String?> jobCompensation = ValueNotifier(null);
  final ValueNotifier<File?> jobImage = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (!didPop) {
          CustomDialog.backWithoutSaveDialog(context);
        }
      },
      child: Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.createJob,
          onLeadingTap: () {
            CustomDialog.backWithoutSaveDialog(context);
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
        body: ListView(
          padding: 24.0.horizontalPad(),
          children: [
            30.h.verticalSpace,
            AuthTextField(
              label: AppStrings.jobTitle,
              hint: AppStrings.enterJobTitle,
            ),
            16.h.verticalSpace,
            AuthTextField(
              label: AppStrings.description,
              hint: AppStrings.writeDescription,
              minLine: 5,
              maxLine: 5,
            ),
            16.h.verticalSpace,
            AuthTextField(
              label: AppStrings.requiredQualification,
              hint: '',
            ),
            16.h.verticalSpace,
            AuthTextField(
              label: AppStrings.salary,
              hint: '\$100',
            ),
            30.h.verticalSpace,
            Text(
              AppStrings.requiredTags,
              style: context.labelLarge.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            18.h.verticalSpace,
            ValueListenableBuilder(
              valueListenable: jobSport,
              builder: (_, sport, c) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: CustomBottomSheet.selectableTagBox(
                    context,
                    title: AppStrings.sport,
                    options: AppStrings.sports,
                    isMultiple: true,
                    value: sport,
                    onTap: (p0) => jobSport.value = p0,
                  ),
                );
              },
            ),
            30.h.verticalSpace,
            ValueListenableBuilder(
              valueListenable: jobType,
              builder: (_, type, c) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: CustomBottomSheet.selectableTagBox(
                    context,
                    title: AppStrings.jobType,
                    options: AppStrings.jobTypes,
                    isMultiple: true,
                    value: type,
                    onTap: (p0) => jobType.value = p0,
                  ),
                );
              },
            ),
            // 30.h.verticalSpace,
            // ValueListenableBuilder(
            //   valueListenable: jobCompensation,
            //   builder: (_, type, c) {
            //     return Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: CustomBottomSheet.selectableTagBox(
            //         context,
            //         title: AppStrings.compensation,
            //         options: AppStrings.compensations,
            //         isMultiple: true,
            //         value: type,
            //         onTap: (p0) => jobCompensation.value = p0,
            //       ),
            //     );
            //   },
            // ),
            30.h.verticalSpace,
            ValueListenableBuilder(
              valueListenable: jobImage,
              builder: (_, image, c) {
                return CustomCard.uploadFileWithDottedBorder(
                  context,
                  file: image,
                  title: AppStrings.uploadImage,
                  onTap: () => HelperFuctions.pickImage().then(
                    (value) => jobImage.value = value,
                  ),
                  onDelete: () => jobImage.value = null,
                );
              },
            ),
          ],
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
                onTap: () => Navigator.pop(context),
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
                onTap: () => CustomDialog.businessFundsAlert(
                  context,
                  onCancel: () => Navigator.pop(context),
                  onConfirm: () => Navigator.popAndPushNamed(
                    context,
                    RouteName.businessAddFund,
                  ),
                ),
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
