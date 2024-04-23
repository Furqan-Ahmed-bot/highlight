import 'package:highlight/features/business/business_job_alert_fragment/provider/job_alert_fragment_provider.dart';
import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessJobApplicantsView extends StatelessWidget {
  const BusinessJobApplicantsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(context, title: AppStrings.viewApplicants),
      body: ListView.separated(
        padding: [20.h, 24.w].symetricPad(),
        itemBuilder: (_, i) => businessJobRequest(context),
        separatorBuilder: (_, i) => G.divider(
          context,
          h: 32.h,
        ),
        itemCount: 6,
      ),
    );
  }

  static Widget businessJobRequest(BuildContext context) {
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
                "1 day",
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
                onTap: () =>
                    Navigator.pushNamed(context, RouteName.athleteProfile),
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
                      "William Roy sent a job request",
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
                              ref
                                  .read(businessMainHomeProvider.notifier)
                                  .setIndex(1);
                              // Navigator.popUntil(
                              //   context,
                              //   (route) => route.isFirst,
                              // );
                              ref.read(jobAlerProvider.notifier).update(
                                    (state) => state = 2,
                                  );
                              Navigator.pushNamedAndRemoveUntil(context,
                                  RouteName.businessMainHome, (route) => false);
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
                            onTap: () {},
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
                            onTap: () {
                              ref
                                  .read(businessMainHomeProvider.notifier)
                                  .setIndex(1);

                              ref.read(jobAlerProvider.notifier).update(
                                    (state) => state = 1,
                                  );
                              Navigator.pushNamedAndRemoveUntil(context,
                                  RouteName.businessMainHome, (route) => false);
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
  }
}
