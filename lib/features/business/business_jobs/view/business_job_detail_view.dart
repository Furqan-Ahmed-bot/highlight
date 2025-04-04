// ignore_for_file: prefer_const_constructors_in_immutables, unnecessary_brace_in_string_interps, library_private_types_in_public_api

import 'package:highlight/features/athlete/job/state/job_state.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../business_create_job_fragment/provider/business_job_provider.dart';
import '../../business_job_alert_fragment/provider/job_alert_fragment_provider.dart';
import 'business_job_applicants_view.dart';
import 'business_job_employees_view.dart';

class BusinessJobDetailView extends ConsumerStatefulWidget {
  final jobid;
  BusinessJobDetailView({
    super.key,
    this.jobid,
  });

  @override
  _BusinessJobDetailViewState createState() => _BusinessJobDetailViewState();
}

class _BusinessJobDetailViewState extends ConsumerState<BusinessJobDetailView> {
  @override
  void initState() {
    jobid = widget.jobid;
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final jobsProvider = ref.watch(businessJobProvider.notifier);
    // final JobState = ref.watch(businessJobProvider);
    final jobProvider = ref.watch(jobsidFutureProvider);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.jobDetails,
        titleColor: context.primary,
      ),
      body: jobProvider.when(
        data: (job) {
          return ListView(
            padding: EdgeInsets.symmetric(
              horizontal: 0.055.sw,
              vertical: 0.032.sh,
            ),
            children: [
              if (job != null && job['status'] == 'FILLED' || job != null && job['status'] == 'OPEN') ...[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Note:  Athlete Will Be Paid When Job is Marked as Completed by Business',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                ),
                20.verticalSpace
              ],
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
                            '${job['User']['fullName']}',
                            style: context.titleMedium.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          3.h.verticalSpace,
                          Text(
                            job['User']['createdAt'].toString().formatTimestamp(),
                            style: context.bodySmall.copyWith(
                              color: context.outline,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (job != null && job['status'] == 'COMPLETED')
                    Text(
                      'Job Closed',
                      style: context.titleMedium.copyWith(
                        color: const Color(0XFFDF2623),
                      ),
                    )
                  else if (job != null && job['status'] == 'FILLED')
                    const SizedBox.shrink()
                  else
                    InkWell(
                      onTap: () {
                        CustomBottomSheet.businessjobOptionsSheet(
                          context,
                          jobdata: job,
                          isDarft: job['hasPaid'],
                          onDelete: (job != null)
                              ? () {
                                  CustomDialog.delete(
                                    context,
                                    onDelete: () {
                                      ref.read(businessJobProvider.notifier).deleteJob(job['id'], context);
                                    },
                                  );
                                }
                              : () => CustomDialog.delete(
                                    context,
                                    onDelete: () => Navigator.popUntil(
                                      context,
                                      (route) => route.isFirst,
                                    ),
                                  ),
                        );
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
                          job['bannerImage'],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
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
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              12.h.verticalSpace,
              Text(
                'Caption',
                style: context.bodySmall.copyWith(
                  color: context.outline,
                ),
                maxLines: 2,
              ),
              10.h.verticalSpace,
              G.divider(context, h: 20.h),
              if (job['hasPaid'] == false)
                ...[]
              else ...[
                if (job != null && job['status'] == 'OPEN')
                  CustomTextButton(
                    text: AppStrings.viewApplicants,
                    bgColor: context.primary,
                    fixedSize: Size(262.w, 44.h),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BusinessJobApplicantsView(
                            jobid: job['id'],
                          ),
                        ),
                      );
                    },
                  ),
              ],
              if (job != null && job['status'] == 'FILLED')
                CustomTextButton(
                  text: AppStrings.selectedAthletes,
                  bgColor: context.primary,
                  fixedSize: Size(262.w, 44.h),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BusinessJobEmployeesView(
                        jobid: job['id'],
                      ),
                    ),
                  ),
                ),
              15.h.verticalSpace,
              Text(
                'Title',
                style: context.labelLarge.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              15.h.verticalSpace,
              Text(
                '${job['title']}',
                style: context.bodySmall.copyWith(
                  color: context.outline,
                ),
              ),
              Text(
                'Type',
                style: context.titleLarge.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              15.h.verticalSpace,
              Text(
                '${job['type']}',
                style: context.bodySmall.copyWith(
                  color: context.outline,
                ),
              ),
              15.h.verticalSpace,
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
                    2,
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
              20.h.verticalSpace,
              Text(
                AppStrings.description,
                style: context.labelLarge.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              15.h.verticalSpace,
              Text(
                '${job['description']}',
                style: context.bodySmall.copyWith(
                  color: context.outline,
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
                    '\$ ${job['salary']}',
                    style: context.labelLarge.copyWith(
                      fontWeight: FontWeight.w900,
                      color: context.outline,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
        error: (e, _) => const Center(
          child: Text(
            "Something went wrong ",
          ),
        ),
        loading: () => Center(
          child: Utils.spinkit,
        ),
      ),

      /* JobState.isLoading
          ? Utils.spinkit
          :  */
    );
  }
}
