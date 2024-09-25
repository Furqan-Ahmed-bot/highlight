// ignore_for_file: prefer_const_constructors_in_immutables, unnecessary_brace_in_string_interps

import 'package:highlight/resources/basic_export.dart';

import '../../business_create_job_fragment/provider/business_job_provider.dart';
import '../../business_job_alert_fragment/provider/job_alert_fragment_provider.dart';
import 'business_job_applicants_view.dart';
import 'business_job_employees_view.dart';

class BusinessJobDetailView extends ConsumerWidget {
  final job;
  BusinessJobDetailView({
    super.key,
    this.job,
  });

  @override
  Widget build(BuildContext context , WidgetRef ref) {
   
    print('data ${job}');

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.jobDetails,
        titleColor: context.primary,
      ),
      body: ListView(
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
              if (job != null && job['status']== 'COMPLETED')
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
                     job['bannerImage']
                      // job?.image ?? AppAssets.images.athlete1
                      ,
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
                // if (job != null && job!.status == '')
                  // Positioned(
                  //   top: 0,
                  //   right: 10,
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       ElevatedButton(
                  //         onPressed: () {},
                  //         style: ElevatedButton.styleFrom(
                  //           padding: EdgeInsets.zero,
                  //           maximumSize: Size(
                  //             79.w,
                  //             32.h,
                  //           ),
                  //           minimumSize: Size(
                  //             79.w,
                  //             32.h,
                  //           ),
                  //           backgroundColor: context.onPrimary.withOpacity(0.5),
                  //           shape: RoundedRectangleBorder(
                  //             side: BorderSide(
                  //               color: context.primary,
                  //             ),
                  //             borderRadius: BorderRadius.circular(32.r),
                  //           ),
                  //         ),
                  //         child: Row(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           crossAxisAlignment: CrossAxisAlignment.center,
                  //           children: [
                  //             SvgPicture.asset(
                  //               AppAssets.svg.savedBlue,
                  //               height: 24.h,
                  //               width: 24.w,
                  //             ),
                  //             3.w.horizontalSpace,
                  //             Text(
                  //               AppStrings.save,
                  //               style: context.bodySmall,
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // )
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
           if(job['hasPaid'] == false) ...[]
           else ...[
                  if (job != null && job['status'] == 'OPEN')
            CustomTextButton(
              text: AppStrings.viewApplicants,
              bgColor: context.primary,
              fixedSize: Size(262.w, 44.h),
              onTap: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context) => BusinessJobApplicantsView(jobid: job['id'],)));
              }
            ),
           ],
    
          // Align(
          //   alignment: Alignment.centerLeft,
          //   child: CustomTextButton(
          //     onTap: () => Navigator.pushNamed(
          //       context,
          //       RouteName.businessJobApplicants,
          //     ),
          //     // widget: Text(
          //     //   'Applicants',
          //     //   style: context.labelSmall.copyWith(
          //     //     fontWeight: FontWeight.w700,
          //     //     color: context.onPrimary,
          //     //   ),
          //     // ),
          //     bgColor: context.primary,
          //     fixedSize: Size(124.w, 32.h),
          //   ),
          // ),
          if (job != null && job['status'] == 'FILLED')
            CustomTextButton(
              text: AppStrings.selectedAthletes,
              bgColor: context.primary,
              
              fixedSize: Size(262.w, 44.h),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => BusinessJobEmployeesView(jobid: job['id'],)))
            ),
          // Align(
          //   alignment: Alignment.centerLeft,
          //   child: CustomTextButton(
          //     onTap: () => Navigator.pushNamed(
          //       context,
          //       RouteName.businessJobEmployees,
          //     ),
          //     widget: Text(
          //       AppStrings.employees,
          //       style: context.labelSmall.copyWith(
          //         fontWeight: FontWeight.w700,
          //         color: context.onPrimary,
          //       ),
          //     ),
          //     bgColor: context.primary,
          //     fixedSize: Size(124.w, 32.h),
          //   ),
          // ),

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
          // 20.h.verticalSpace,
    //       Text(
    //         AppStrings.requirements,
    //         style: context.labelLarge.copyWith(
    //           fontWeight: FontWeight.w900,
    //         ),
    //       ),
    //       15.h.verticalSpace,
    //       ...List.generate(
    // job['JobRequiredQualifications'].length,
    //         (i) => Column(
    //           children: [
    //             Container(
    //               padding: EdgeInsets.only(bottom: 10.h),
    //               decoration: BoxDecoration(
    //                 border: Border(
    //                   bottom: BorderSide(
    //                     color: context.outline,
    //                   ),
    //                 ),
    //               ),
    //               child: Row(
    //                 crossAxisAlignment: CrossAxisAlignment.start,
    //                 children: [
    //                   Padding(
    //                     padding: EdgeInsets.only(top: 8.h),
    //                     child: CircleAvatar(
    //                       backgroundColor: context.outline,
    //                       radius: 5,
    //                     ),
    //                   ),
    //                   11.w.horizontalSpace,
    //                   SizedBox(
    //                     width: 361.w,
    //                     child: Text(
    //                       '${job['JobRequiredQualifications'][i]['description']}',
    //                       style: context.bodySmall.copyWith(
    //                         color: context.outline,
    //                       ),
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ),
    //             20.h.verticalSpace,
    //           ],
    //         ),
    //       ),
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
      ),
    );
  }
}
