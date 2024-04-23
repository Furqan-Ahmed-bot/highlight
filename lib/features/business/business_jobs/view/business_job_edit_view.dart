import 'dart:io';

import 'package:highlight/resources/basic_export.dart';

class BusinessEditPostedJob extends StatelessWidget {
  BusinessEditPostedJob({super.key});

  final ValueNotifier<String?> jobSport = ValueNotifier(null);
  final ValueNotifier<String?> jobType = ValueNotifier(null);
  final ValueNotifier<String?> jobCompensation = ValueNotifier(null);
  final ValueNotifier<File?> jobImage = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.editJob,
        actionStr: AppStrings.save,
        onActionTap: () => Navigator.pop(context),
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
            label: AppStrings.requirements,
            hint: '',
          ),
          16.h.verticalSpace,
          AuthTextField(
            label: AppStrings.salary,
            hint: '\$100',
            readOnly: true,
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
          30.h.verticalSpace,
        ],
      ),
    );
  }
}
