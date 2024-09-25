// ignore_for_file: unused_local_variable

import 'package:highlight/features/business/business_job_alert_fragment/provider/job_alert_fragment_provider.dart';
import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessJobApplicantsView extends ConsumerStatefulWidget {
  final jobid;
  const BusinessJobApplicantsView({super.key, this.jobid});

  @override
  ConsumerState<BusinessJobApplicantsView> createState() =>
      _BusinessJobApplicantsViewState();
}

class _BusinessJobApplicantsViewState
    extends ConsumerState<BusinessJobApplicantsView> {
  @override
  void initState() {
    Future.microtask(() {
      Future.microtask(() {
        ref
            .read(businessJobProviderr.notifier)
            .getSpecificJobsAlert('APPLIED', widget.jobid);
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final jobsalertProvider = ref.watch(businessJobProviderr);
    final jobsalertController = ref.read(businessJobProviderr.notifier);
    return Scaffold(
      appBar: CustomAppBar.primary(context, title: AppStrings.viewApplicants),
      body: jobsalertProvider.loading
          ? Utils.spinkit
          : ListView.separated(
              padding: [20.h, 24.w].symetricPad(),
              itemBuilder: (_, i) => businessJobRequest(
                  context, jobsalertProvider.specificJobAlerts[i]),
              separatorBuilder: (_, i) => G.divider(
                context,
                h: 32.h,
              ),
              itemCount: jobsalertProvider.specificJobAlerts.length,
            ),
    );
  }

  Widget businessJobRequest(BuildContext context, jobsAlertData) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final jobsalertController = ref.read(businessJobProviderr.notifier);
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
                  "${jobsAlertData['createdAt'].toString().formatTimestamp()}",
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
                      athleteid: jobsAlertData['userId'],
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
                        "${jobsAlertData['User']['fullName']} sent a job request",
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
                      Consumer(builder: (_, ref, c) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                var data = {'status': 'WAIT_LISTED'};

                                jobsalertController
                                    .changeApplicationStatus(
                                        data, jobsAlertData['id']);
                                    
                                  // jobsalertController
                                  //     .getJobsAlert('WAIT_LISTED');

                                  ref
                                      .read(businessMainHomeProvider.notifier)
                                      .setIndex(1);

                                  ref.read(jobAlerProvider.notifier).update(
                                        (state) => state = 2,
                                      );
                                  Navigator.pushNamedAndRemoveUntil(
                                      context,
                                      RouteName.businessMainHome,
                                      (route) => false);
                         
                              },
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
                              onTap: () {
                                var data = {'status': 'REJECTED'};
                                jobsalertController.changeApplicationStatus(
                                    data, jobsAlertData['id']);
                              },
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
                              onTap: () async {
                                 ref
                                    .read(businessMainHomeProvider.notifier)
                                    .setIndex(1);

                                ref.read(jobAlerProvider.notifier).update(
                                      (state) => state = 2,
                                    );
                                Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    RouteName.businessMainHome,
                                    (route) => false);
                                final dynamic data = {'status': 'HIRED'};
                                await jobsalertController
                                    .changeApplicationStatus(
                                  data,
                                  jobsAlertData['id'],
                                );
                               
                                /*  var data = {'status': 'HIRED'};
                                await jobsalertController
                                    .changeApplicationStatus(
                                        data, jobsAlertData['id'])
                                    .then((value) {
                                  // jobsalertController.getJobsAlert('HIRED');
                                  ref
                                      .read(businessMainHomeProvider.notifier)
                                      .setIndex(1);

                                  ref.read(jobAlerProvider.notifier).update(
                                        (state) => state = 2,
                                      );
                                  Navigator.pushNamedAndRemoveUntil(
                                      context,
                                      RouteName.businessMainHome,
                                      (route) => false);
                                });*/
                              },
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
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
