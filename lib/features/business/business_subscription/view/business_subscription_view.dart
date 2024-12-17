// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_string_interpolations

import 'dart:io';

import 'package:highlight/resources/basic_export.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:win32/win32.dart';

import '../../../auth/provider/auth_provider.dart';

class BusinessSubscriptionView extends ConsumerStatefulWidget {
  const BusinessSubscriptionView({super.key});

  @override
  ConsumerState<BusinessSubscriptionView> createState() => _BusinessSubscriptionViewState();
}

class _BusinessSubscriptionViewState extends ConsumerState<BusinessSubscriptionView> {
  int selectedIndex = 0;
  List subscriptionPlans = [
    {
      'title': 'Premium Bi-Annual',
      'content':
          'Highlight your business as a verified Premium Business user. Premium Businesses have specially marked profiles, can directly message athletes, can post unlimited jobs, and can make deals with every athlete on the platform with no university or geographical limits. For just \$999.99 every 6 months',
      'Plan': '\$999.99'
    },
    {
      'title': 'Premium Monthly',
      'content':
          'Highlight your business as a verified Premium Business user. Premium Businesses have specially marked profiles, can directly message athletes, can post unlimited jobs and can make deals with every athlete on the platform with no university or geographical limits. For just \$199.99 per month.',
      'Plan': '\$199.99'
    },
    {
      'title': 'Standard Yearly',
      'content':
          'As a Standard Business user, you can take advantage of the discounted annual rate of \$499, making it an ideal choice for businesses looking to establish a strong presence within the university network while keeping costs affordable. This plan offers five posts per month to showcase your offerings, along with the ability to message university athletes directly, ensuring seamless communication. For just \$499.99 per Year.',
      'Plan': '\$499.99'
    },
    {
      'title': 'Standard Monthly',
      'content':
          'As a Standard Business user, you can enhance your visibility and connect directly with registered university athletes to grow your reach and impact. This plan offers five posts per month to showcase your offerings, along with the ability to message university athletes directly, ensuring seamless communication. For just \$49.99 per month.',
      'Plan': '\$49.99'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final authController = ref.read(authStateProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.mySubscription,
      ),
      body: Center(
        child: Column(
          // Use Column here
          children: [
            Expanded(
              // Expanded is now a child of Column
              child: CarouselSlider.builder(
                itemCount: subscriptionPlans.length,
                itemBuilder: (context, index, realIndex) {
                  return subscriptionController.offerings == null
                      ? Center(child: Text('Unable to get Subscriptions'))
                      : Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            padding: 10.0.allPad(),
                            decoration: BoxDecoration(
                              color: context.onPrimary,
                              borderRadius: BorderRadius.circular(20.r),
                              boxShadow: [
                                BoxShadow(color: const Color(0X1F353535), offset: const Offset(0, 3), blurRadius: 20.r),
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
                                  Platform.isAndroid
                                      ? subscriptionController.offerings!.current!.availablePackages[index].storeProduct.identifier
                                          .split(':')[1] // Split by ':' and take the second part
                                          .split('-') // Split by '-'
                                          .map((word) => word[0].toUpperCase() + word.substring(1)) // Capitalize each word
                                          .join(' ')
                                      : subscriptionController
                                          .offerings!.current!.availablePackages[index].storeProduct.title, // Join words with a space
                                  style: TextStyle(fontSize: 16), // Add your desired style here
                                ),
                                6.h.verticalSpace,
                                Text(
                                  '${subscriptionController.offerings!.current!.availablePackages[index].storeProduct.priceString}',
                                  style: TextStyle(color: context.outline, fontSize: 40),
                                  textAlign: TextAlign.center,
                                ),
                                19.h.verticalSpace,
                                Expanded(
                                  child: Container(
                                    padding: [12.h, 20.w].symetricPad(),
                                    decoration: BoxDecoration(
                                      color: context.primary,
                                      borderRadius: BorderRadius.circular(15.r),
                                      boxShadow: [
                                        BoxShadow(color: const Color(0X33141414), offset: const Offset(0, 4), blurRadius: 16.r),
                                      ],
                                      border: Border.all(
                                        color: const Color(0X1A808285),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 30),
                                      child: Text(
                                        '${subscriptionPlans[index]['content']}',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.lato(
                                          fontSize: 17.sp,
                                          color: context.onPrimary,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                },
                options: CarouselOptions(
                  onPageChanged: (index, reason) {
                    selectedIndex = index;
                    print(selectedIndex);
                  },
                  initialPage: 0,
                  enlargeCenterPage: true,
                  aspectRatio: 0.75,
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
          onTap: () async {
            // Navigator.pushNamed(
            //   context,
            //   RouteName.businessSelectPayment,
            //   arguments: const MyArguments(
            //     data: PaymentFor.subscriptionUpgrade,
            //   ),
            // );
            Utils.loader(context);
            await subscriptionController.purchaseSubscription(subscriptionController.offerings!.current!.availablePackages[selectedIndex], context);

            await Future.delayed(
              const Duration(seconds: 4),
              () {
                authController.getBusinessProfile(isProfileUpdated: false, context: context);
              },
            );
          },
          bgColor: context.primary,
          text: AppStrings.subscribe,
        ),
      ),
    );
  }

  Widget purchasePackageWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13.7),
        // decoration: const DottedDecoration(
        //   color: Colors.white,
        //   strokeWidth: 0.5,
        // ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Icon(Icons.check),
                ),
                const SizedBox(
                  width: 14,
                ),
                Expanded(
                  child: Text(
                    'Lorem ipsum dolor sit amet, consecte adipiscing elit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            Divider(
              color: Colors.grey,
              thickness: 0.5,
            )
          ],
        ),
      ),
    );
  }
}
