import 'package:highlight/resources/basic_export.dart';

class EmployeeDetailView extends StatelessWidget {
  const EmployeeDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.userProfile,
        action: IconButton(
          onPressed: () => userProfileOptionsSheet(context),
          icon: Icon(
            Icons.more_vert,
            color: context.tertiary,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        children: [
          mainDetailBox(context),
          20.h.verticalSpace,
          secondaryDetailBox(context),
          20.h.verticalSpace,
          Text(
            AppStrings.photosVideos,
            style: context.labelLarge.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          16.h.verticalSpace,
          SizedBox(
            height: 0.3.sh,
            width: 1.sw,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  mainAxisExtent: 117),
              itemCount: 6,
              itemBuilder: (_, i) {
                return Container(
                  height: 117.h,
                  width: 117.w,
                  decoration: BoxDecoration(
                    color: context.primary,
                    borderRadius: BorderRadius.circular(7.r),
                    image: DecorationImage(
                      image: AssetImage(AppAssets.images.athlete1),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 0.055.sw,
          right: 0.055.sw,
          bottom: 0.035.sh,
          top: 0.016.sh,
        ),
        child: CustomTextButton(
          onTap: () => jobDoneDialog(context),
          bgColor: context.primary,
          text: AppStrings.jobDone,
        ),
      ),
    );
  }

  static dynamic jobDoneDialog(
    BuildContext context, {
    String subTitle = '',
    String buttonText = '',
    VoidCallback? onTap,
    double? buttonRadius,
  }) {
    return showDialog(
      context: context,
      builder: (context) => Material(
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 382.w,
              padding: EdgeInsets.symmetric(vertical: 30.h),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: context.onPrimary,
                  boxShadow: [
                    BoxShadow(
                      color: context.onPrimary.withOpacity(0.2),
                      blurRadius: 25,
                    )
                  ]),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppAssets.svg.walletOrange,
                    height: 104.h,
                    width: 104.w,
                  ),
                  24.h.verticalSpace,
                  Text(
                    AppStrings.jobDone,
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(
                    'Payment has been deducted from\nyour wallet',
                    style: context.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  24.h.verticalSpace,
                  CustomTextButton(
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    text: AppStrings.okay,
                    bgColor: context.primary,
                    fixedSize: Size(181.w, 44.h),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget mainDetailBox(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: G.cardDecoration1(context),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomImages.userAvatar(
                    context,
                    height: 72.h,
                    width: 72.w,
                    borderLinearWidth: 4,
                    borderWhiteWidth: 2,
                  ),
                  15.w.horizontalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Jhon Smith',
                        style: context.labelLarge.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      7.h.verticalSpace,
                      Text(
                        'Athletics',
                        style: context.bodySmall.copyWith(
                          color: context.secondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      7.h.verticalSpace,
                      Text(
                        '23, Male, New York, USA',
                        style: context.bodySmall.copyWith(
                          color: context.outline,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, RouteName.businessSingleChat),
                child: SvgPicture.asset(
                  AppAssets.svg.chatBlue,
                ),
              ),
            ],
          ),
          G.divider(context, h: 38.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              detailCountBox(
                context,
                AppAssets.svg.footBall,
                AppStrings.football,
              ),
              SizedBox(
                height: 46.h,
                child: VerticalDivider(
                  thickness: 1,
                  width: 78.w,
                  color: context.outline,
                ),
              ),
              detailCountBox(
                context,
                AppAssets.svg.medal,
                AppStrings.position,
              ),
              SizedBox(
                height: 46.h,
                child: VerticalDivider(
                  thickness: 1,
                  width: 78.w,
                  color: context.outline,
                ),
              ),
              detailCountBox(
                context,
                '4.5',
                AppStrings.rating,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget secondaryDetailBox(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
      decoration: G.cardDecoration1(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          aboutDetailRow(
            context,
            label: AppStrings.school,
            value: 'School Name ABC',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.age,
            value: '20 years old',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.years,
            value: 'Intermediate',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.sport,
            value: 'Basketball',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.zoomId,
            value: '000-000-0000',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.position,
            value: '4.5',
          ),
          24.h.verticalSpace,
          socialMediaBar(context),
          24.h.verticalSpace,
          ...aboutDetailColumn(
            context,
            label: AppStrings.biography,
            value:
                'The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form,The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form,',
          ),
        ],
      ),
    );
  }

  Widget detailCountBox(BuildContext context, String icon, label) {
    return Column(
      children: [
        SizedBox(
          // height: 24,
          child: label == AppStrings.rating
              ? Text(
                  icon,
                  style: context.headlineSmall.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                )
              : SvgPicture.asset(
                  icon,
                  height: 24,
                  width: 24,
                ),
        ),
        7.5.h.verticalSpace,
        Text(
          label,
          style: context.labelSmall.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget socialMediaBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Social Media Followers:',
          style: context.titleMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        12.w.horizontalSpace,
        SvgPicture.asset(AppAssets.svg.facbookIcon),
        7.w.horizontalSpace,
        Text(
          '2.3k',
          style: context.titleMedium.copyWith(
            color: context.outline,
          ),
        ),
        12.w.horizontalSpace,
        SvgPicture.asset(AppAssets.svg.instagramIcon),
        7.w.horizontalSpace,
        Text(
          '2.5k',
          style: context.titleMedium.copyWith(
            color: context.outline,
          ),
        ),
      ],
    );
  }

  Widget aboutDetailRow(BuildContext context, {required String label, value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: context.titleMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        12.w.horizontalSpace,
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 256.w),
          child: Text(
            value,
            style: context.titleMedium.copyWith(
              color: context.outline,
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> aboutDetailColumn(BuildContext context,
      {required String label, value}) {
    return [
      Text(
        '$label:',
        style: context.titleMedium.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      10.h.horizontalSpace,
      Text(
        value,
        style: context.titleMedium.copyWith(
          color: context.outline,
        ),
      ),
    ];
  }

  dynamic userProfileOptionsSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: 1.sw,
          height: 221.h,
          decoration: BoxDecoration(
            color: context.onPrimary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30.r),
              topRight: Radius.circular(15.r),
            ),
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 53.h,
                    width: 63.w,
                    decoration: BoxDecoration(
                        color: context.onPrimary,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(15.r),
                          bottomLeft: Radius.circular(30.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: context.tertiary.withOpacity(0.1),
                            offset: const Offset(-2, 2),
                            blurRadius: 15,
                          )
                        ]),
                    child: Icon(
                      Icons.close,
                      size: 30.sp,
                      color: const Color(0XFF002461),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                ),
                child: Column(
                  children: [
                    19.h.verticalSpace,
                    InkWell(
                      onTap: () => Navigator.pushNamed(
                        context,
                        RouteName.reportJob,
                      ),
                      child: Row(
                        children: [
                          15.w.horizontalSpace,
                          SvgPicture.asset(AppAssets.svg.report),
                          28.w.horizontalSpace,
                          Text(
                            AppStrings.reportProfile,
                            style: context.titleLarge.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    19.h.verticalSpace,
                    const Divider(
                      color: Color(0XFF9BA8BB),
                    ),
                    16.h.verticalSpace,
                    Row(
                      children: [
                        15.w.horizontalSpace,
                        SvgPicture.asset(AppAssets.svg.copy),
                        28.w.horizontalSpace,
                        Text(
                          AppStrings.copyLink,
                          style: context.titleLarge.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
