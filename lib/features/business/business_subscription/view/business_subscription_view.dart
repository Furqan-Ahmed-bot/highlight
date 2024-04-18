import 'package:highlight/resources/basic_export.dart';

class BusinessSubscriptionView extends StatelessWidget {
  const BusinessSubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.mySubscription,
      ),
      body: Center(
        child: Stack(
          children: [
            Positioned(
              top: 99.h,
              right: 20.w,
              left: 20.w,
              child: Container(
                height: 407.h,
                decoration: BoxDecoration(
                  color: context.onPrimary.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(30.r),
                  boxShadow: [
                    BoxShadow(
                        color: const Color(0X1F353535),
                        offset: const Offset(0, 3),
                        blurRadius: 20.r),
                  ],
                  border: Border.all(
                    color: const Color(0X1A363636),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 99.h,
              right: 33.w,
              left: 33.w,
              child: Container(
                height: 471.h,
                decoration: BoxDecoration(
                  color: context.primary.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(15.r),
                  boxShadow: [
                    BoxShadow(
                        color: const Color(0X33141414),
                        offset: const Offset(0, 4),
                        blurRadius: 16.r),
                  ],
                  border: Border.all(
                    color: const Color(0X1A808285),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 65.h,
              right: 50.w,
              left: 50.w,
              child: Container(
                padding: 10.0.allPad(),
                decoration: BoxDecoration(
                  color: context.onPrimary,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                        color: const Color(0X1F353535),
                        offset: const Offset(0, 3),
                        blurRadius: 20.r),
                  ],
                  border: Border.all(
                    color: const Color(0X1A363636),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    9.h.verticalSpace,
                    Text(
                      'Subscription Package',
                      style: context.headlineSmall
                          .copyWith(fontWeight: FontWeight.w900),
                    ),
                    6.h.verticalSpace,
                    Text(
                      'Lorem ipsum dolor sit amet, consecte\nadipiscing elit',
                      style: context.labelSmall.copyWith(
                        color: context.outline,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    19.h.verticalSpace,
                    Container(
                      height: 448.h,
                      padding: [12.h, 20.w].symetricPad(),
                      decoration: BoxDecoration(
                        color: context.primary,
                        borderRadius: BorderRadius.circular(15.r),
                        boxShadow: [
                          BoxShadow(
                              color: const Color(0X33141414),
                              offset: const Offset(0, 4),
                              blurRadius: 16.r),
                        ],
                        border: Border.all(
                          color: const Color(0X1A808285),
                        ),
                      ),
                      child: Text(
                        'Highlight your business as a verified Premium Business user. Premium Businesses have specially marked profiles, can directly message athletes, and can make deals with every athlete on the platform with no school or geographical limits.\n\n Individual plan only. \$200/month automatically charged after 2 months free. Cancel anytime. Not available for users who have already tried Premium.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.lato(
                          fontSize: 17.sp,
                          color: context.onPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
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
        child: CustomTextButton(
          onTap: () {
            Navigator.pushNamed(
              context,
              RouteName.businessSelectPayment,
              arguments: const MyArguments(
                data: PaymentFor.subscriptionUpgrade,
              ),
            );
          },
          bgColor: context.primary,
          text: AppStrings.subscribe,
        ),
      ),
    );
  }
}
