// ignore_for_file: sized_box_for_whitespace, avoid_print, unused_local_variable, unnecessary_brace_in_string_interps, prefer_const_constructors, avoid_unnecessary_containers, unnecessary_string_interpolations, prefer_if_null_operators

import 'dart:io';
import 'package:highlight/features/athlete/home/provider/athlete_main_home_provider.dart';
import 'package:highlight/features/athlete/home/view/athlete_main_home_view.dart';
import 'package:highlight/resources/basic_export.dart';
import 'package:intl/intl.dart';
import '../athlete/athlete_business_profile/provider/athlete_search_business_provider.dart';
import '../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../athlete/athlete_home_fragment/provider/athlete_home_provider.dart';
import '../athlete/athlete_wallet/provider/athlete_wallet_provider.dart';
import '../athlete/chat/view/athlete_chat_fragment_view.dart';
import '../athlete/job/view/job_detail_view.dart';
import '../business/business_jobs/view/business_job_detail_view.dart';
import '../business/business_profile/provider/business_profile_provider.dart';
import 'package:badges/badges.dart' as badges;

import '../business/home/provider/business_main_home_provider.dart';

class CustomCard {
  static Widget uploadFileWithDottedBorder(
    BuildContext context, {
    String? title,
    File? file,
    dynamic networkImage = '',
    VoidCallback? onTap,
    VoidCallback? onDelete,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 143.h,
        decoration: BoxDecoration(
          color: context.onPrimary,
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
            color: context.onInverseSurface.withOpacity(0.80),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  file != null
                      ? SizedBox(
                          height: 50.h,
                          width: 50.w,
                          child: file.isImage()
                              ? Icon(
                                  Icons.image,
                                  size: 50.sp,
                                )
                              : SvgPicture.asset(
                                  AppAssets.svg.file,
                                  fit: BoxFit.cover,
                                ),
                        )
                      : networkImage.isNotEmpty
                          ? SizedBox(
                              height: 100.h,
                              width: 350.w,
                              child: Image.network(
                                networkImage,
                                fit: BoxFit.cover,
                              ))
                          : SizedBox(
                              height: 18.h,
                              width: 18.w,
                              child: SvgPicture.asset(
                                AppAssets.svg.uploadFile,
                              ),
                            ),
                  10.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 300.w,
                        child: Text(
                          file != null
                              ? HelperFuctions.getFileName(file)
                              : (title ??
                                  AppStrings.uploadResumeAndCoverLetter),
                          style: context.titleMedium.copyWith(
                            color: file != null
                                ? context.primary
                                : context.outline,
                            overflow: TextOverflow.ellipsis,
                          ),
                          textAlign: TextAlign.center,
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
                              color: context.onPrimary,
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

  static Widget uploadFile(
    BuildContext context, {
    String? title,
    File? file,
    VoidCallback? onTap,
    VoidCallback? onDelete,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 186.h,
        decoration: G.cardDecoration1(context),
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
                    style: context.titleMedium.copyWith(
                      color: file != null ? context.primary : context.outline,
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
                          color: context.onPrimary,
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
    );
  }

  static Widget postJob(BuildContext context,
      {jobData, String? id, bool routeToBusiness = true, job}) {
    job ??= JobModel.fromMap(G.demoJob(id: id));
    ValueNotifier<bool> isSaved = ValueNotifier(false);
    return Consumer(builder: (context, WidgetRef ref, child) {
      final getAllJobs = ref.watch(athleteHomeProviderNotifier.notifier);
      final jobProvider = ref.read(athleteHomeProviderNotifier.notifier);
      final jobProviderState = ref.read(athleteHomeProviderNotifier);
      return InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => JobDetailView(
                        jobId: jobData['id'],
                      )));
        },
        child: Container(
          padding: EdgeInsets.all(10.h),
          decoration: G.cardDecoration1(context),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: !routeToBusiness
                        ? () {}
                        : () => Navigator.pushNamed(
                              context,
                              RouteName.showBusinessProfile,
                              arguments: MyArguments(
                                data: jobData['User'],
                              ),
                            ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        jobData["User"]['profilePicture'] == null
                            ? CustomImages.userAvatar(context)
                            : SizedBox(
                                height: 40,
                                width: 40,
                                child: ClipOval(
                                  child: Image.network(
                                      jobData["User"]['profilePicture']),
                                ),
                              ),
                        12.w.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${jobData['User']['fullName']}',
                              style: context.titleMedium.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            3.h.verticalSpace,
                            Text(
                              jobData['createdAt'].toString().formatTimestamp(),
                              style: context.bodySmall.copyWith(
                                color: context.outline,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      CustomBottomSheet.athletejobOptionsSheet(context,
                          jobid: jobData['id']);
                    },
                    child: Icon(
                      Icons.more_vert,
                      color: context.tertiary,
                      size: 25.sp,
                    ),
                  )
                ],
              ),
              16.h.verticalSpace,
              InkWell(
                onTap: () {
                  // Navigator.pushNamed(
                  //   context,
                  //   RouteName.jobDetail,
                  //   arguments: MyArguments(
                  //     data: job,
                  //   ),
                  // );
                },
                child: SizedBox(
                  height: 163.h,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(7.r),
                    child: Image.network(jobData['bannerImage']),
                  ),
                ),
              ),
              12.h.verticalSpace,
              Text(
                '${jobData['title']}',
                style: context.bodySmall.copyWith(
                  color: context.outline,
                ),
                maxLines: 2,
              ),
              6.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      jobProvider.saveJob(context, jobData['id']);
                      //isSaved.value = !isSaved.value;
                      jobProvider.addToSaveList(jobData['id'], '');
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          jobProviderState.savedJobsForUi
                                  .contains(jobData['id'])
                              ? AppAssets.svg.savedBlueFilled
                              : AppAssets.svg.savedBlue,
                        ),
                        // ValueListenableBuilder(
                        //     valueListenable:
                        //   isSaved,
                        //     builder: (_, v, c) {
                        //       return SvgPicture.asset(
                        //         v
                        //             ? AppAssets.svg.savedBlueFilled
                        //             : AppAssets.svg.savedBlue,
                        //       );
                        //     }),
                        3.w.horizontalSpace,
                        Text(
                          AppStrings.save,
                          style: context.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (jobData['JobApplications'].isNotEmpty) {
                      } else {
                        Navigator.pushNamed(
                          context,
                          RouteName.jobApply,
                          arguments: MyArguments(
                              data: jobData['id'],
                              otherData: jobData['JobApplications']),
                        );
                      }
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
                      backgroundColor: context.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7.r),
                      ),
                    ),
                    child: Text(
                      jobData['JobApplications'].isNotEmpty
                          ? 'Applied'
                          : AppStrings.applyNow,
                      style: context.labelSmall.copyWith(
                        color: context.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  static Widget athleteMyJob(BuildContext context,
      {JobModel? job, String? id, String? status, jobdata}) {
    job ??= JobModel.fromMap(G.demoJob(id: id, status: status));
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => JobDetailView(
                      jobId: jobdata['Job']['id'],
                    )));
      },
      //  Navigator.pushNamed(
      //   context,
      //   RouteName.jobDetail,
      //   arguments: MyArguments(
      //     data: jobdata['Job']['id'],
      //   ),
      // ),
      child: Container(
        padding: EdgeInsets.all(20.h),
        decoration: G.cardDecoration1(context),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomImages.userAvatar(
                  context,
                  height: 72.h,
                  width: 72.w,
                  borderLinearWidth: 3.5,
                  borderWhiteWidth: 3,
                ),
                15.w.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${jobdata['Job']['title']}',
                      style: context.titleLarge.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      '${jobdata['Job']['type']}',
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      jobdata['Job']['createdAt'].toString().formatTimestamp(),
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      'New York, US',
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Text(
              job.status == 'closed'
                  ? 'Completed'
                  : job.status == 'open'
                      ? ''
                      : job.status.capatiliaze(),
              style: context.titleMedium.copyWith(
                color: job.status == 'applied' ? Colors.orange : AppColor.green,
              ),
            )
          ],
        ),
      ),
    );
  }

  static Widget scheduleJob(BuildContext context, scheduleData,
      {JobModel? job, String? id}) {
    DateTime parsedDateTime = DateTime.parse(scheduleData['meetingDateTime']);

    // Format the date and time separately
    String formattedDate =
        DateFormat('yyyy-MM-dd').format(parsedDateTime); // e.g., 2024-01-01
    String formattedTime = DateFormat('HH:mm:a').format(parsedDateTime);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 20.w),
      decoration: G.cardDecoration1(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          scheduleDetailRow(
            context,
            label: AppStrings.job,
            value: scheduleData['agenda'],
          ),
          9.h.verticalSpace,
          scheduleDetailRow(
            context,
            label: AppStrings.date,
            value: formattedDate,
          ),
          9.h.verticalSpace,
          scheduleDetailRow(
            context,
            label: AppStrings.time,
            value: formattedTime,
          ),
          16.h.verticalSpace,
          ...scheduleDetailColumn(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PaymentWebView(
                          url: scheduleData['zoomMeetingLink'])));
            },
            context,
            label: AppStrings.zoomMeetingLink,
            value: scheduleData['zoomMeetingLink'],
          ),
        ],
      ),
    );
  }

  static Widget savedJob(BuildContext context,
      {JobModel? job, String? id, savedJobsdata}) {
    job ??= JobModel.fromMap(G.demoJob(id: id));
    ValueNotifier<bool> isFavorite = ValueNotifier(true);

    return Consumer(builder: (context, WidgetRef ref, child) {
      final getSavedJobs = ref.watch(athleteHomeProviderNotifier.notifier);
      final getSavedJobState = ref.watch(athleteHomeProviderNotifier);
      return InkWell(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => JobDetailView(
                        jobId: savedJobsdata['Job']['id'],
                      )));
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
          decoration: G.cardDecoration1(context),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox.square(
                dimension: 100.w,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(7.r),
                  child: Image.network(
                    savedJobsdata['Job']['bannerImage'],
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              12.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${savedJobsdata['Job']['title']}',
                      style: context.bodySmall.copyWith(
                        color: context.surfaceVariant,
                      ),
                      maxLines: 3,
                    ),
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7.r),
                          boxShadow: [
                            BoxShadow(
                              color: context.primary.withOpacity(
                                0.3,
                              ),
                              blurRadius: 25,
                              spreadRadius: -12,
                              offset: const Offset(0, 18),
                            ),
                          ]),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            RouteName.jobApply,
                            arguments: MyArguments(
                              data: savedJobsdata['Job']['id'],
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          maximumSize: Size(
                            130.w,
                            32.h,
                          ),
                          minimumSize: Size(
                            130.w,
                            32.h,
                          ),
                          backgroundColor: context.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7.r),
                          ),
                        ),
                        child: Text(
                          AppStrings.applyNow,
                          style: context.labelSmall.copyWith(
                            color: context.onPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              22.w.horizontalSpace,
              InkWell(
                onTap: () {
                  // isFavorite.value = !isFavorite.value;

                  getSavedJobs.saveJob(context, savedJobsdata['Job']['id']);
                  getSavedJobs.addToSaveList(savedJobsdata['Job']['id'], '');
                },
                child: SvgPicture.asset(
                  getSavedJobState.savedJobsForUi
                          .contains(savedJobsdata['Job']['id'])
                      ? AppAssets.svg.savedBlueFilled
                      : AppAssets.svg.savedBlue,
                ),
              ),
              // ValueListenableBuilder(
              //     valueListenable: isFavorite,
              //     builder: (_, _isFavourite, c) {
              //       return InkWell(
              //         onTap: (){
              //           // isFavorite.value = !isFavorite.value;

              //            getSavedJobs.saveJob(context, savedJobsdata['Job']['id']);
              //             getSavedJobs.addToSaveList(savedJobsdata['Job']['id'] , '');
              //           },
              //         child:  SvgPicture.asset(
              //                   getSavedJobState.savedJobsForUi.contains(savedJobsdata['Job']['id'])?
              //                        AppAssets.svg.savedBlueFilled
              //                        : AppAssets.svg.savedBlue,
              //                 ),
              //       );
              //     })
            ],
          ),
        ),
      );
    });
  }

  static Widget businessProfileSuggestion(
    BuildContext context, {
    bool premium = true,
    bool showDetail = false,
    final bussinessinfo,
  }) {
    ValueNotifier<bool> isFavorite = ValueNotifier(false);
    return Consumer(builder: (context, WidgetRef ref, child) {
      final athleteBusinessProvider =
          ref.watch(athleteSearchBusinessProvider.notifier);
      final athleteBusinessProviderState =
          ref.watch(athleteSearchBusinessProvider);
      return InkWell(
        onTap: !showDetail
            ? () {}
            : () => Navigator.pushNamed(context, RouteName.showBusinessProfile,
                arguments: MyArguments(
                  data: bussinessinfo,
                )),
        child: bussinessinfo == null
            ? Container()
            : Container(
                width: 382.w,
                decoration: G.cardDecoration1(context),
                padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 40,
                          width: 40,
                          child: ClipOval(
                            child: Image.network(bussinessinfo[
                                        'profilePicture'] !=
                                    null
                                ? bussinessinfo['profilePicture']
                                : "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAJ0AAACUCAMAAAC+99ssAAAAOVBMVEX///+vs7Tu7uyssLHx8e+pra78/Pz39/eytrfIy8u2ubq8v7/f4N7p6efv8PDEx8fY2drQ0tLj5OUxwHkOAAAEv0lEQVR4nO2b0RKjIAxFKwFR0CL+/8cuaretVgkS0J1Z7mNn2h4TkpCAj0dRUVFRUVFRUVFRUVFR0X+tWsqnk5R3g6xVy+fQGtVULzXa2O4p67u5nJ5dq0EIqL4F7pNK2/FeM8pBN9Ua7BuxUma8DW004ojsTSig7e+AGzRgbLNEdbkB5eD+NVQg9HhliIw6nG3mA/O8ik0G+nTNZ68x33CebZJQFyw/Z7gYtmvMNzaxcBOfzpueuzivvvFUxuCoWxLbJNFlo6PDOWXCS2C5STBkoTNJ4PI4t7aJ4Koczk0IVwmWGG48V1j9ApU27/UJ2SY8nbJq1NHl6wjPJqRrU/p1wUu3JRgTW25SsqUnVQY6aBPR2eR+nSTSdEPyhOVObGHAJInbsAoG0ChtWqO1OuxwN99IUTKeDf5HU9s1dD1jnDPWd1aFrAVQCegCTAdV2zustzjvdABegu2AxM0gTMe/4Ra+gC0+vWIEVH+7ZZv5+gCjU1OyxFddt8M286EPRs55eJk4gnNCN9NAKxg16p7hGA7HE7RdvETYROuDYwyrgZpE1yERq/xwvEOeriL1t5hjBy+cE/IDpHpRIxGrMTjWI3SUqEU27OANicW3iPEok5UBeXLUdG7lIWuDsPD8+RQ0ajrnWuV/wPhygWQ7sAF0zN8wETKeRJ4bjdhJ/owMJpoO29p1AXDc+n8jPh8//Su66UPoBj9dE02HjCeS0InoPR5Wx1J4VkQnvCEBHWsRuuiEhzSyAaWCoZU2Hx2yfVqE9D/xszxsCIDsn2b1SFbKRydGFA5tLuI9i0VFgGu5v9xQ6LCMUiks43H0J+IzCjosxo2HzgTiszFD20XovXh4S1tVsXAhAx7l9ysOFz/qQXZQs/E8vuXIznP+fvwOCu+1fXi8D5jUC8LwPeSAB9oDuDFk3CwIgx6k63nhqb3Q4EPYKTih6wk94rEbPs5HEzYKp3SMAfOxWaAcH/+wdW3o7LilDBiDz2QBtB263qkbWoXej3qLNJzFKu2KDyqlVHPmVIA45Qk4q4BG761/UCEnA7QJGZrxRGNH3pkNCEDT9gxffcTp4sNfi6CxjE9h0FvdzM6d/FspM7w+3mJvv088yuOeqIVqZnvFad9Za4xpXXCwd/z6J+/0w6jjQQPo9UCbL0x8dT7AmS8rk49Tjk9Tdo8pdorGcVeW4Px9v5RD4zkJ2OogL1FjYtJuNQPt33ZuzDfsbgjiRygf7SUVYUJGKF94407sprly9DuJAnya/YP3a71El/G2YXsebkotP/ZPdA95s4EHby9xiLc5WCFs2TdaH+WhTewB3nqQl/Cy0fdWEk6kkjWeXf1KMrhH/fFt2FhsH+8T/cluo8x6r+mgM4ojvedRqS+R/Z2HRC66l/H+dlFN6quzS/MYdoByjLeURUqbuK+lZITME30amyrTvVSHB0FzbJ9cZs9zaVZqYahwLjAoswmvTGyq+4jbPNeNnWoyHGM57+FLKlzedxhoeDz3CxY1BS4z26Ro813zZl6c+bJ79a3z5uNXvtJYn+O7lG1WON/1bDNf2CzgttdUUQfzm9/xrQ8tyO9GW1TXUvLNOErK+l9A+1L90t0cRUVFRUVFRUVFRUVFRSn0B4LKQqxeTzDOAAAAAElFTkSuQmCC"),
                          ),
                        ),
                        12.w.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '${bussinessinfo['fullName']}',
                                  // 'Test',
                                  style: context.titleLarge.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                11.w.horizontalSpace,
                                if (premium)
                                  SvgPicture.asset(AppAssets.svg.premium)
                              ],
                            ),
                            3.h.verticalSpace,
                            Text(
                              '${bussinessinfo['address']}',
                              // 'Test',
                              style: context.bodySmall.copyWith(
                                color: context.outline,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        athleteBusinessProvider.addBussinessToFavorite(
                            context, bussinessinfo['id']);
                        athleteBusinessProvider.addToFavorite(
                            bussinessinfo['id'], '');
                        // isFavorite.value = !isFavorite.value;
                      },
                      child: Container(
                          height: 36.h,
                          width: 36.w,
                          padding: EdgeInsets.all(6.h),
                          decoration: BoxDecoration(
                              color: context.onPrimary,
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: const Color(0X1A03384C)),
                              boxShadow: [
                                BoxShadow(
                                  color: context.shadow.withOpacity(0.1),
                                  offset: const Offset(0, 3),
                                  blurRadius: 10,
                                )
                              ]),
                          child: SvgPicture.asset(
                            athleteBusinessProviderState.addedToFavorite
                                    .contains(bussinessinfo['id'])
                                ? AppAssets.svg.favoriteActive
                                : AppAssets.svg.favorite,
                          )

                          // ValueListenableBuilder(
                          //   valueListenable: isFavorite,
                          //   builder: (_, v, c) {
                          //     return SvgPicture.asset(
                          //       v
                          //           ? AppAssets.svg.favoriteActive
                          //           : AppAssets.svg.favorite,
                          //     );
                          //   },
                          // ),
                          ),
                    )
                  ],
                ),
              ),
      );
    });
  }

  static Widget favoriteBusinessSuggestion(
    BuildContext context, {
    bool premium = true,
    bool showDetail = false,
    final bussinessinfo,
  }) {
    print('Business Info ${bussinessinfo}');
    ValueNotifier<bool> isFavorite = ValueNotifier(false);
    return bussinessinfo.isEmpty
        ? Container()
        : InkWell(
            onTap: !showDetail
                ? () {}
                : () =>
                    Navigator.pushNamed(context, RouteName.showBusinessProfile,
                        arguments: MyArguments(
                          data: bussinessinfo,
                        )),
            child: Container(
              width: 382.w,
              decoration: G.cardDecoration1(context),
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
                                '${bussinessinfo['Business']['fullName']}',
                                //'Test',
                                style: context.titleLarge.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              11.w.horizontalSpace,
                              if (premium)
                                SvgPicture.asset(AppAssets.svg.premium)
                            ],
                          ),
                          3.h.verticalSpace,
                          Text(
                            //  '${bussinessinfo['Business']['address']}',
                            'Test',
                            style: context.bodySmall.copyWith(
                              color: context.outline,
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
                          color: context.onPrimary,
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0X1A03384C)),
                          boxShadow: [
                            BoxShadow(
                              color: context.shadow.withOpacity(0.1),
                              offset: const Offset(0, 3),
                              blurRadius: 10,
                            )
                          ]),
                      child: ValueListenableBuilder(
                        valueListenable: isFavorite,
                        builder: (_, v, c) {
                          return SvgPicture.asset(
                            v
                                ? AppAssets.svg.favoriteActive
                                : AppAssets.svg.favorite,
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

  static Widget chatCard(BuildContext context, data, {String? title}) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 20.h,
        horizontal: 10.w,
      ),
      decoration: G.cardDecoration1(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (data['icon'] != null) ...[
            SizedBox(
              height: 40,
              width: 40,
              child: ClipOval(
                child: Image.network(data['icon']),
              ),
            ),
          ],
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
                      '${data['name']}',
                      style: context.titleLarge.copyWith(
                        color: context.inversePrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (data['lastMessage'] != null) ...[
                      Text(
                        '${data['lastMessage']['createdAt'].toString().formatTimestamp()}',
                        style: context.labelSmall.copyWith(
                          color: context.surfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              6.h.verticalSpace,
              ConstrainedBox(
                constraints: BoxConstraints(minWidth: 39.w, maxWidth: 270.w),
                child: Row(
                  children: [
                    if (data['lastMessage'] != null) ...[
                      Container(
                        width: 0.55.sw,
                        child: Text(
                          '${data['lastMessage']['content']}',
                          style: context.titleMedium.copyWith(
                            color: context.surfaceVariant,
                          ),
                          maxLines: 2,
                        ),
                      ),
                    ],
                    Spacer(),
                    if (data['unreadMessagesCount'] == 0)
                      ...[]
                    else ...[
                      badges.Badge(
                        badgeStyle: const badges.BadgeStyle(
                            badgeColor: Color(0xFF262E3C)),
                        badgeContent: Text(
                          data['unreadMessagesCount'].toString(),
                          style: TextStyle(
                              fontSize: 9.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ]
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  static Widget message(BuildContext context,
      {bool isMe = false, final messages, final userid}) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final athleteBusinessProvider =
          ref.watch(athleteSearchBusinessProvider.notifier);
      final business = ref.watch(businessProfileProvider).user;
      final athelete = ref.watch(athleteCreateProfileProvider).atheletedata;
      // if (athelete != null) {
      //   if (messages['senderId'] == athelete.id) {
      //     isMe = true;
      //   }
      // } else {
      //   if (messages['senderId'] == business!.id) {
      //     isMe = true;
      //   }
      // }

      return Row(
        mainAxisAlignment: messages['senderId'] == userid
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (messages['senderId'] == userid) 56.w.horizontalSpace,
          if (messages['senderId'] != userid) ...[
            SizedBox(
              height: 30,
              width: 30,
              child: ClipOval(
                child: Image.network(messages["User"]['profilePicture']),
              ),
            ),
            16.w.horizontalSpace,
          ],
          Column(
            crossAxisAlignment: messages['senderId'] == userid
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.end,
            children: [
              20.h.verticalSpace,
              Container(
                constraints: BoxConstraints(maxWidth: 0.6.sw),
                padding: EdgeInsets.only(
                    top: 10.h,
                    left: messages['senderId'] == userid ? 20.w : 10.w,
                    right: messages['senderId'] != userid ? 20.w : 10.w,
                    bottom: 20.h),
                decoration: BoxDecoration(
                  color: messages['senderId'] == userid
                      ? context.onPrimary
                      : context.primary,
                  border: Border.all(
                    color: messages['senderId'] == userid
                        ? context.onInverseSurface.withOpacity(0.1)
                        : context.onPrimary.withOpacity(0.1),
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(7.r),
                    bottomRight: Radius.circular(7.r),
                    topRight: Radius.circular(
                        messages['senderId'] != userid ? 7.r : 0.r),
                    topLeft: Radius.circular(
                        messages['senderId'] == userid ? 7.r : 0.r),
                  ),
                  boxShadow: [
                    messages['senderId'] == userid
                        ? BoxShadow(
                            color: context.surface.withOpacity(
                              0.06,
                            ),
                            blurRadius: 20,
                            offset: const Offset(0, 6),
                          )
                        : BoxShadow(
                            color: context.primary.withOpacity(
                              0.35,
                            ),
                            blurRadius: 25,
                            offset: const Offset(0, 18),
                            spreadRadius: -12),
                  ],
                ),
                child: messages['content'] == 'attachment'
                    ? messages['attachment'].runtimeType == List
                        ? messages['attachment'].length < 2
                            ? Wrap(
                                children: List.generate(
                                  messages['attachment'].length,
                                  (i) => Container(
                                    child: Image.network(
                                      messages['attachment'][i],
                                      height: 150.h,
                                      width: 350.w,
                                    ),
                                  ),
                                ),
                              )
                            : GridView.builder(
                                itemCount: messages['attachment'].length,
                                shrinkWrap: true,
                                gridDelegate:
                                    SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 100, // Number of columns

                                  crossAxisSpacing:
                                      1, // Spacing between columns
                                  mainAxisSpacing: 3, // Spacing between rows
                                  childAspectRatio: 0.75,
                                ),
                                itemBuilder: (BuildContext context, int index) {
                                  return Container(
                                      child: Image.network(
                                          messages['attachment'][index]));
                                })
                        : Image(
                            image: NetworkImage('${messages['attachment']}'))
                    : Text(
                        messages['content'] != null ? messages['content'] : '',
                        style: context.titleMedium.copyWith(
                          color: messages['senderId'] == userid
                              ? context.surfaceVariant
                              : context.onPrimary,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
              ),
              10.h.verticalSpace,
              Text(
                messages['createdAt'].toString().formatTimestamp(),
                style: context.labelSmall.copyWith(
                  color: context.surfaceVariant,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
          if (messages['senderId'] != userid) 56.w.horizontalSpace,
          if (messages['senderId'] == userid) ...[
            16.w.horizontalSpace,
            CustomImages.userAvatar(
              context,
              height: 40.h,
              width: 40.w,
              borderWhiteWidth: 0,
              borderLinearWidth: 2,
            )
          ],
        ],
      );
    });
  }

  static Widget meetingSchedule(BuildContext context) {
    return Container(
      decoration: G.cardDecoration1(context),
      padding: 20.0.allPad(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: AlignmentDirectional.center,
            child: Text(
              AppStrings.meetingSchedule,
              style: context.titleLarge.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          30.h.verticalSpace,
          meetingScheduleRow(
            context,
            label: AppStrings.job,
            value: 'Lorem ipsum dolor',
          ),
          10.h.verticalSpace,
          meetingScheduleRow(
            context,
            label: AppStrings.date,
            value: '1.12.2023',
          ),
          10.h.verticalSpace,
          meetingScheduleRow(
            context,
            label: AppStrings.time,
            value: '12:00 PM',
          ),
          10.h.verticalSpace,
          meetingScheduleRow(
            context,
            label: AppStrings.job,
            value: 'Lorem ipsum dolor',
          ),
          10.h.verticalSpace,
          Text(
            '${AppStrings.zoomMeetingLink}:',
            style: context.titleMedium.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          10.h.verticalSpace,
          Text(
            "The standard chunk of Lorem Ipsum used since the 1500s is below for those interested. Section",
            style: context.titleMedium.copyWith(
              color: context.secondary,
              fontWeight: FontWeight.w300,
              decorationColor: context.secondary,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }

  static Widget notification(BuildContext context, notificationsData) {
    return Consumer(builder: (_, ref, c) {
      return InkWell(
        onTap: () {
          if (notificationsData['notificationType'] == 'PRIVATE_CHAT') {
            Navigator.pop(context);
            ref.read(athleteMainHomeProvider.notifier).setIndex(2);
          } else if (notificationsData['notificationType'] == 'GROUP_CHAT') {
            Navigator.pop(context);
            ref.read(athleteMainHomeProvider.notifier).setIndex(2);
          } else if (notificationsData['notificationType'] ==
              'APPLICATION_WAIT_LISTED') {
            Navigator.pop(context);

            Navigator.pushNamed(
              context,
              RouteName.athleteJobs,
            );
          } else if (notificationsData['notificationType'] ==
              'APPLICATION_REJECTED') {
            Navigator.pop(context);

            Navigator.pushNamed(
              context,
              RouteName.athleteJobs,
            );
          } else if (notificationsData['notificationType'] ==
              'APPLICATION_SELECTED') {
            Navigator.pop(context);

            Navigator.pushNamed(
              context,
              RouteName.athleteJobs,
            );
          } else if (notificationsData['notificationType'] == 'JOB_COMPLETED') {
            Navigator.pop(context);

            Navigator.pushNamed(
              context,
              RouteName.athleteJobs,
            );
          }
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
          decoration: G.cardDecoration1(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      '${notificationsData['title']}',
                      style: context.titleMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    'Today',
                    style: context.labelSmall,
                  ),
                ],
              ),
              10.h.verticalSpace,
              Text(
                '${notificationsData['description']}',
                style: context.bodySmall.copyWith(
                  color: context.outline,
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
      );
    });
  }

  static Widget bussinessnotification(BuildContext context, notificationsData) {
    return Consumer(builder: (_, ref, c) {
      return InkWell(
        onTap: () {
          if (notificationsData['notificationType'] == 'JOB_APPLICATION') {
            Navigator.pop(context);
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => BusinessJobDetailView(
                          jobid: notificationsData['metadata']['jobId'],
                        )));
          } else if (notificationsData['notificationType'] == 'PRIVATE_CHAT') {
            Navigator.pop(context);
            ref.read(businessMainHomeProvider.notifier).setIndex(3);
          }
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 12.w),
          decoration: G.cardDecoration1(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      '${notificationsData['title']}',
                      style: context.titleMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    'Today',
                    style: context.labelSmall,
                  ),
                ],
              ),
              10.h.verticalSpace,
              Text(
                '${notificationsData['description']}',
                style: context.bodySmall.copyWith(
                  color: context.outline,
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
      );
    });
  }

  static Widget athleteSuggestion(BuildContext context, data) {
    return InkWell(
      onTap: () => Navigator.pushNamed(
        context,
        RouteName.athleteProfile,
        arguments: MyArguments(
          athleteid: data['id'],
        ),
      ),
      child: SizedBox(
        height: 200.h,
        width: 153.w,
        child: Stack(
          children: [
            Positioned(
              top: 32.h,
              bottom: 15.h,
              right: 0,
              left: 0,
              child: Container(
                decoration: G.cardDecoration1(context),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    52.h.verticalSpace,
                    Container(
                      width: 100,
                      child: Text('${data['fullName']}',
                          style: context.labelLarge,
                          overflow: TextOverflow.ellipsis),
                    ),
                    7.h.verticalSpace,
                    Text(
                      'Athletics',
                      style: context.bodySmall.copyWith(
                        color: context.secondary,
                      ),
                    ),
                    7.h.verticalSpace,
                    Container(
                      width: 80,
                      child: Text(
                        '${data['address']}',
                        style: context.bodySmall.copyWith(
                            color: context.outline,
                            overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                height: 40,
                width: 40,
                child: ClipOval(
                  child: Image(
                    image: NetworkImage(
                      data['profilePicture'].toString(),
                    ),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: CustomTextButton(
                onTap: () => CustomDialog.premiumSubscriptionAlert(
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
                        RouteName.businessBuyPremiumView,
                      );
                    },
                  ),
                ),
                fixedSize: Size(113.w, 32.h),
                widget: Text(
                  AppStrings.message,
                  style: context.labelSmall.copyWith(
                    color: context.onPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget businessJobRequest(BuildContext context, String status,
      {VoidCallback? onWait,
      VoidCallback? onAccept,
      VoidCallback? onReject,
      VoidCallback? onMessage,
      final jobAlertData}) {
    return Container(
      decoration: G.cardDecoration1(context),
      padding: 20.0.allPad(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.jobRequest,
                style: context.titleMedium,
              ),
              Text(
                jobAlertData['createdAt'].toString().formatTimestamp(),
                style: context.labelSmall.copyWith(
                  color: context.outline,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          20.h.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => Navigator.pushNamed(
                  context,
                  RouteName.athleteProfile,
                  arguments: MyArguments(
                    athleteid: jobAlertData['User']['id'],
                  ),
                ),
                child: CustomImages.userAvatar(
                  context,
                  height: 65.h,
                  width: 65.h,
                  borderLinearWidth: 3,
                  borderWhiteWidth: 3,
                ),
              ),
              16.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${jobAlertData['User']['fullName']} sent a job request",
                      style: context.titleMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Lorem ipsum dolor sit amet consectetur adipiscing taciti aenean luctus nullam",
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                      ),
                      maxLines: 2,
                    ),
                    30.h.verticalSpace,
                    if (status == 'accepted')
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomTextButton(
                            onTap: onMessage,
                            fixedSize: Size(113.w, 32.h),
                            bgColor: context.primary,
                            widget: Text(
                              AppStrings.message,
                              style: context.labelSmall.copyWith(
                                color: context.onPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (status == 'none')
                            InkWell(
                              onTap: onWait,
                              child: Text(
                                AppStrings.waitList,
                                style: context.titleMedium.copyWith(
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                  decorationColor: context.primary,
                                ),
                              ),
                            ),
                          30.w.horizontalSpace,
                          InkWell(
                            onTap: onReject,
                            child: Text(
                              AppStrings.reject,
                              style: context.titleMedium.copyWith(
                                fontWeight: FontWeight.bold,
                                color: context.error,
                                decoration: TextDecoration.underline,
                                decorationColor: context.error,
                              ),
                            ),
                          ),
                          30.w.horizontalSpace,
                          InkWell(
                            onTap: onAccept,
                            child: Text(
                              AppStrings.accept,
                              style: context.titleMedium.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColor.green,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColor.green,
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// reusable widget for card
  static Widget meetingScheduleRow(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '$label:',
          style: context.titleMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: context.titleMedium.copyWith(
            color: context.outline,
          ),
        ),
      ],
    );
  }

  static Widget scheduleDetailRow(BuildContext context,
      {required String label, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: context.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 256.w),
          child: Text(
            value,
            style: context.bodySmall.copyWith(
              color: context.outline,
            ),
          ),
        ),
      ],
    );
  }

  static List<Widget> scheduleDetailColumn(BuildContext context,
      {required String label, value, void Function()? onTap}) {
    return [
      Text(
        '$label:',
        style: context.bodySmall.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      9.h.verticalSpace,
      InkWell(
        onTap: onTap,
        child: Text(
          value,
          style: context.bodySmall.copyWith(
            color: context.secondary,
            fontWeight: FontWeight.w300,
            decoration: TextDecoration.underline,
            decorationColor: context.secondary,
          ),
        ),
      ),
    ];
  }

  static Widget draftJob(BuildContext context, jobData) {
    return Container(
      padding: EdgeInsets.all(10.h),
      decoration: G.cardDecoration1(context),
      child: Column(
        children: [
          SizedBox(
            height: 163.h,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(7.r),
                  child: Image.network(
                    jobData['bannerImage'].isNotEmpty
                        ? jobData['bannerImage']
                        : AppAssets.images.athlete1,
                    fit: BoxFit.fill,
                    // job?.image ?? AppAssets.images.athlete1
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                    onPressed: () => Navigator.popAndPushNamed(
                      context,
                      RouteName.businessEditPostedJob,
                      arguments: MyArguments(data: jobData, otherData: true),
                    ),
                    icon: SvgPicture.asset(
                      AppAssets.svg.editWhite,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          12.h.verticalSpace,
          Text(
            "${jobData['description']}",
            style: context.bodySmall.copyWith(
              color: context.outline,
            ),
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  static Widget businessMyJob(BuildContext context,
      {JobModel? job, String? id, String? status, dynamic data}) {
    job ??= JobModel.fromMap(G.demoJob(id: id, status: status));
    //job ??= JobModel.fromMap(data);
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteName.businessJobDetail,
          arguments: MyArguments(
            data: data['id'],
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(10.h),
        decoration: G.cardDecoration1(context),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomImages.userAvatar(context),
                    12.w.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          data['User']['fullName'],
                          style: context.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        3.h.verticalSpace,
                        Text(
                          data['createdAt'].toString().formatTimestamp(),
                          style: context.bodySmall.copyWith(
                            color: context.outline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            16.h.verticalSpace,
            SizedBox(
              height: 163.h,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7.r),
                child: Image.network(data['bannerImage']
                    // job.image.isNotEmpty ? job.image : AppAssets.images.athlete1
                    // job?.image ?? AppAssets.images.athlete1

                    ),
              ),
            ),
            12.h.verticalSpace,
            Text(
              data['title'],
              style: context.bodySmall.copyWith(
                color: context.outline,
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
