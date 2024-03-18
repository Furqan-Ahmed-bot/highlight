import 'dart:io';

import 'package:highlight/features/athlete_home_fragment/services/athlete_home_sevices.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/resources/widgets/bottom_sheet.dart';

class CustomCard {
  static Widget uploadFile(
    context, {
    String? title,
    File? file,
    VoidCallback? onTap,
    VoidCallback? onDelete,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 143.h,
        decoration: BoxDecoration(
          color: colors.onPrimary,
          borderRadius: BorderRadius.circular(
            7.r,
          ),
          boxShadow: G.primaryShadow(context),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7.r),
          child: DottedBorder(
            strokeWidth: 1,
            dashPattern: const [7, 7],
            color: colors.onInverseSurface.withOpacity(0.80),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  file != null
                      ? SizedBox(
                          height: 50.h,
                          width: 50.w,
                          child: SvgPicture.asset(
                            AppAssets.svg.file,
                            fit: BoxFit.cover,
                          ),
                        )
                      : SizedBox(
                          height: 18.h,
                          width: 18.w,
                          child: SvgPicture.asset(AppAssets.svg.uploadFile)),
                  10.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        file != null
                            ? HelperFuctions.getFileName(file)
                            : (title ?? AppStrings.uploadResumeAndCoverLetter),
                        style: textStyles.titleMedium?.copyWith(
                          color: file != null ? colors.primary : colors.outline,
                        ),
                      ),
                      if (file != null) ...[
                        5.w.horizontalSpace,
                        SizedBox.square(
                          dimension: 16.h,
                          child: IconButton(
                            onPressed: onDelete,
                            style: IconButton.styleFrom(
                              padding: EdgeInsets.zero,
                              backgroundColor: Colors.red,
                              fixedSize: Size(
                                16.w,
                                16.h,
                              ),
                            ),
                            iconSize: 12,
                            icon: Icon(
                              Icons.close,
                              color: colors.onPrimary,
                            ),
                          ),
                        )
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget postJob(BuildContext context, {JobModel? job, String? id}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    job ??= JobModel.fromMap({'id': id ?? '1', ...G.demoJob});
    return Container(
      padding: EdgeInsets.all(10.h),
      decoration: G.cardDecoration1(colors),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, RouteName.showBusinessProfile),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomImages.userAvatar(context),
                    12.w.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          job.name,
                          style: textStyles.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        3.h.verticalSpace,
                        Text(
                          job.timeStamp.capatiliaze(),
                          style: textStyles.bodySmall?.copyWith(
                            color: colors.outline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  CustomBottomSheet.jobOptionsSheet(context);
                },
                child: Icon(
                  Icons.more_vert,
                  color: colors.tertiary,
                  size: 25.sp,
                ),
              )
            ],
          ),
          16.h.verticalSpace,
          InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                RouteName.jobDetail,
                arguments: MyArguments(
                  data: job,
                ),
              );
            },
            child: SizedBox(
              height: 163.h,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7.r),
                child: Image.asset(
                    job.image.isNotEmpty ? job.image : AppAssets.images.athlete1
                    // job?.image ?? AppAssets.images.athlete1

                    ),
              ),
            ),
          ),
          12.h.verticalSpace,
          Text(
            job.imageCaption,
            style: textStyles.bodySmall?.copyWith(
              color: colors.outline,
            ),
            maxLines: 2,
          ),
          6.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    AppAssets.svg.savedBlue,
                  ),
                  3.w.horizontalSpace,
                  Text(
                    AppStrings.save,
                    style: textStyles.bodySmall,
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    RouteName.jobApply,
                    arguments: MyArguments(
                      data: job,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  maximumSize: Size(
                    115.w,
                    32.h,
                  ),
                  minimumSize: Size(
                    115.w,
                    32.h,
                  ),
                  backgroundColor: colors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7.r),
                  ),
                ),
                child: Text(
                  AppStrings.applyNow,
                  style: textStyles.labelSmall?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget scheduleJob(BuildContext context, {JobModel? job, String? id}) {
    final colors = Theme.of(context).colorScheme;
    job ??= JobModel.fromMap({'id': id ?? '1', ...G.demoJob});
    return Container(
      padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 20.w),
      decoration: G.cardDecoration1(colors),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          scheduleDetailRow(
            context,
            label: AppStrings.job,
            value: job.name,
          ),
          9.h.verticalSpace,
          scheduleDetailRow(
            context,
            label: AppStrings.date,
            value: job.date,
          ),
          9.h.verticalSpace,
          scheduleDetailRow(
            context,
            label: AppStrings.time,
            value: job.time,
          ),
          16.h.verticalSpace,
          ...scheduleDetailColumn(
            context,
            label: AppStrings.zoomMeetingLink,
            value: job.zoomMeetingLink,
          ),
        ],
      ),
    );
  }

  static Widget scheduleDetailRow(context,
      {required String label, required String value}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: textStyles.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 256.w),
          child: Text(
            value,
            style: textStyles.bodySmall?.copyWith(
              color: colors.outline,
            ),
          ),
        ),
      ],
    );
  }

  static List<Widget> scheduleDetailColumn(context,
      {required String label, value}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return [
      Text(
        '$label:',
        style: textStyles.bodySmall?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      9.h.verticalSpace,
      Text(
        value,
        style: textStyles.bodySmall?.copyWith(
          color: colors.secondary,
          fontWeight: FontWeight.w300,
          decoration: TextDecoration.underline,
          decorationColor: colors.secondary,
        ),
      ),
    ];
  }

  static Widget businessProfileSuggestion(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    ValueNotifier<bool> isFavorite = ValueNotifier(false);
    return InkWell(
      onTap: () => Navigator.pushNamed(context, RouteName.showBusinessProfile),
      child: Container(
        decoration: G.cardDecoration1(colors),
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    Row(
                      children: [
                        Text(
                          'Business ABC',
                          style: textStyles.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        11.w.horizontalSpace,
                        SvgPicture.asset(AppAssets.svg.premium)
                      ],
                    ),
                    3.h.verticalSpace,
                    Text(
                      '23, Male, New York',
                      style: textStyles.bodySmall?.copyWith(
                        color: colors.outline,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            InkWell(
              onTap: () => isFavorite.value = !isFavorite.value,
              child: Container(
                height: 36.h,
                width: 36.w,
                padding: EdgeInsets.all(6.h),
                decoration: BoxDecoration(
                    color: colors.onPrimary,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0X1A03384C)),
                    boxShadow: [
                      BoxShadow(
                        color: colors.shadow.withOpacity(0.1),
                        offset: const Offset(0, 3),
                        blurRadius: 10,
                      )
                    ]),
                child: ValueListenableBuilder(
                  valueListenable: isFavorite,
                  builder: (_, v, c) {
                    return SvgPicture.asset(
                      v ? AppAssets.svg.favoriteActive : AppAssets.svg.favorite,
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  static Widget singleChatCard(BuildContext context,{String? title}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 20.h,
        horizontal: 10.w,
      ),
      decoration: G.cardDecoration1(colors),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomImages.userAvatar(
            context,
            height: 60.h,
            width: 60.w,
            borderLinearWidth: 1.5,
            borderWhiteWidth: 1.5,
          ),
          16.w.horizontalSpace,
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ConstrainedBox(
                     constraints: BoxConstraints(minWidth: 39.w, maxWidth: 280.w),
           
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title ?? 'Bussiness ABC',
                      style: textStyles.titleLarge?.copyWith(
                        color: colors.inversePrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '12:30',
                      style: textStyles.labelSmall?.copyWith(
                        color: colors.surfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              6.h.verticalSpace,
              ConstrainedBox(
                constraints: BoxConstraints(minWidth: 39.w, maxWidth: 256.w),
                child: Text(
                  '1.10.33 from "de Finibus Bonorum etadipiscing elit tincidunt taciti Dolor sit',
                  style: textStyles.titleMedium?.copyWith(
                    color: colors.surfaceVariant,
                  ),
                  maxLines: 2,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
