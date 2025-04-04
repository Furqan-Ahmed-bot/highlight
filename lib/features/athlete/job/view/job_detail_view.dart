// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:highlight/features/athlete/athlete_jobs/provider/athelete_job_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../athlete_home_fragment/provider/athlete_home_provider.dart';

class JobDetailView extends ConsumerStatefulWidget {
  final jobId;

  JobDetailView({
    super.key,
    this.jobId,
  });

  @override
  ConsumerState<JobDetailView> createState() => _JobDetailViewState();
}

class _JobDetailViewState extends ConsumerState<JobDetailView> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(athleteHomeProviderNotifier.notifier).getSingleJob(widget.jobId);
    });
    super.initState();
  }

  ValueNotifier<bool> isSaved = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    final getSingleJob = ref.watch(athleteHomeProviderNotifier);
    final jobProvider = ref.watch(athleteHomeProviderNotifier.notifier);
    final jobProviderState = ref.watch(athleteHomeProviderNotifier);
    return Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.jobDetails,
          titleColor: context.primary,
        ),
        body: getSingleJob.loading
            ? Center(child: Utils.spinkit)
            : ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: 0.055.sw,
                  vertical: 0.032.sh,
                ),
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              // Navigator.pushNamed(
                              //   context,
                              //   RouteName.showBusinessProfile,
                              //   arguments: MyArguments(
                              //     data: getSingleJob.singleJob['User'],
                              //   ),
                              // );
                            },
                            child: SizedBox(
                              height: 40,
                              width: 40,
                              child: ClipOval(
                                child: Image.network(
                                  getSingleJob.singleJob['bannerImage'],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          12.w.horizontalSpace,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${getSingleJob.singleJob['title']}',
                                style: context.titleMedium.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              3.h.verticalSpace,
                              Text(
                                getSingleJob.singleJob['createdAt'] != null ? getSingleJob.singleJob['createdAt'].toString().formatTimestamp() : '',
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
                          CustomBottomSheet.athletejobOptionsSheet(context, jobid: getSingleJob.singleJob['id']);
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
                  SizedBox(
                    height: 163.h,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          top: 0,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(7.r),
                            child: Image.network(
                              getSingleJob.singleJob['bannerImage']
                              // job?.image ?? AppAssets.images.athlete1
                              ,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: 10,
                          right: 10,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.sponsorship,
                                style: context.labelSmall.copyWith(
                                  color: context.onPrimary,
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  // isSaved.value = !isSaved.value;
                                  jobProvider.saveJob(context, getSingleJob.singleJob['id']);
                                  //isSaved.value = !isSaved.value;
                                  jobProvider.addToSaveList(getSingleJob.singleJob['id'], '');
                                },
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  maximumSize: Size(
                                    79.w,
                                    32.h,
                                  ),
                                  minimumSize: Size(
                                    79.w,
                                    32.h,
                                  ),
                                  backgroundColor: context.onPrimary.withOpacity(0.5),
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                      color: context.primary,
                                    ),
                                    borderRadius: BorderRadius.circular(32.r),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      jobProviderState.savedJobsForUi.contains(getSingleJob.singleJob['id'])
                                          ? AppAssets.svg.savedBlueFilled
                                          : AppAssets.svg.savedBlue,
                                    ),

                                    // ValueListenableBuilder(
                                    //   valueListenable:
                                    //   isSaved,
                                    //   builder: (context, value, child) =>
                                    //       SvgPicture.asset(
                                    //     value
                                    //         ? AppAssets.svg.savedBlueFilled
                                    //         : AppAssets.svg.savedBlue,
                                    //     height: 24.h,
                                    //     width: 24.w,
                                    //   ),
                                    // ),
                                    3.w.horizontalSpace,
                                    Text(
                                      AppStrings.save,
                                      style: context.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  // 12.h.verticalSpace,
                  // Text(
                  //   'job.imageCaption',
                  //   style: context.bodySmall.copyWith(
                  //     color: context.outline,
                  //   ),
                  //   maxLines: 2,
                  // ),
                  G.divider(context),
                  Text(
                    'Title',
                    style: context.labelLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    '${getSingleJob.singleJob['title']}',
                    style: context.bodySmall.copyWith(
                      color: context.outline,
                    ),
                  ),
                  15.h.verticalSpace,

                  if (getSingleJob.singleJob['JobRequiredQualifications'].isNotEmpty) ...[
                    Wrap(
                      runAlignment: WrapAlignment.start,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          AppStrings.tags,
                          style: context.titleLarge.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        12.w.horizontalSpace,
                        ...List.generate(
                          getSingleJob.singleJob['JobRequiredQualifications'] == null
                              ? 0
                              : getSingleJob.singleJob['JobRequiredQualifications'].length,
                          (index) => Padding(
                            padding: EdgeInsets.only(right: 18.w),
                            child: Text(
                              'Test',
                              style: context.bodySmall.copyWith(
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],

                  15.h.verticalSpace,
                  // Text(
                  //   AppStrings.jobType,
                  //   style: context.titleLarge.copyWith(
                  //     fontWeight: FontWeight.w900,
                  //   ),
                  // ),
                  // 15.h.verticalSpace,
                  Text(
                    AppStrings.description,
                    style: context.labelLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  15.h.verticalSpace,
                  Text(
                    '${getSingleJob.singleJob['description']}',
                    style: context.bodySmall.copyWith(
                      color: context.outline,
                    ),
                  ),
                  // 20.h.verticalSpace,
                  // Text(
                  //   AppStrings.requirements,
                  //   style: context.labelLarge.copyWith(
                  //     fontWeight: FontWeight.w900,
                  //   ),
                  // ),
                  15.h.verticalSpace,
                  ...List.generate(
                    getSingleJob.singleJob['JobRequiredQualifications'] == null ? 0 : getSingleJob.singleJob['JobRequiredQualifications'].length,
                    (i) => Column(
                      children: [
                        Container(
                          padding: EdgeInsets.only(bottom: 10.h),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: context.outline,
                              ),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 8.h),
                                child: CircleAvatar(
                                  backgroundColor: context.outline,
                                  radius: 5,
                                ),
                              ),
                              11.w.horizontalSpace,
                              SizedBox(
                                width: 361.w,
                                child: Text(
                                  getSingleJob.singleJob['JobRequiredQualifications'][i]['description'],
                                  style: context.bodySmall.copyWith(
                                    color: context.outline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        20.h.verticalSpace,
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.salary,
                        style: context.labelLarge.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        '\$ ${getSingleJob.singleJob['salary']}',
                        style: context.labelLarge.copyWith(
                          fontWeight: FontWeight.w900,
                          color: context.outline,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
        bottomNavigationBar: getSingleJob.singleJob['UserSavedJobs'] != null
            ? Padding(
                padding: EdgeInsets.only(
                  left: 0.055.sw,
                  right: 0.055.sw,
                  bottom: 0.035.sh,
                  top: 0.016.sh,
                ),
                child: getSingleJob.singleJob['status'] == 'COMPLETED'
                    ? CustomTextButton(
                        onTap: () {},
                        bgColor: context.primary,
                        text: 'Completed',
                      )
                    : CustomTextButton(
                        onTap: () {
                          if (getSingleJob.singleJob['JobApplications'].isEmpty) {
                            Navigator.pushNamed(
                              context,
                              RouteName.jobApply,
                              arguments: MyArguments(data: getSingleJob.singleJob['id']),
                            );
                          } else if (getSingleJob.singleJob['status'] == 'FILLED') {
                            jobProvider.MarkAsComplete(context, getSingleJob.singleJob['id']);
                          }
                        },
                        bgColor: context.primary,
                        text: getSingleJob.singleJob['status'] == 'FILLED'
                            ? 'Mark as Complete'
                            : getSingleJob.singleJob['JobApplications'].isNotEmpty
                                ? 'Applied'
                                : AppStrings.applyNow,
                      ),
              )
            : null);
  }
}
