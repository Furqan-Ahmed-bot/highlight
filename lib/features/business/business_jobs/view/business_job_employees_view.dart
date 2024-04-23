import 'package:highlight/resources/basic_export.dart';

class BusinessJobEmployeesView extends StatelessWidget {
  BusinessJobEmployeesView({super.key});

  final List<String> subTitles = [
    'Completed job!',
    'Pending job!',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.selectedAthletes,
      ),
      body: ListView.separated(
        padding: [20.h, 24.w].symetricPad(),
        itemBuilder: (_, i) => jobEmployeeCard(context, subTitles[i]),
        separatorBuilder: (_, i) => G.divider(
          context,
          h: 32.h,
        ),
        itemCount: subTitles.length,
      ),
    );
  }

  static Widget jobEmployeeCard(BuildContext context, String subTitle) {
    return InkWell(
      onTap: subTitle.toLowerCase().trim().contains('pending')
          ? () {}
          : () => Navigator.pushNamed(
                context,
                RouteName.businessEmployeeDetail,
              ),
      child: Container(
        decoration: G.cardDecoration1(context),
        padding: 20.0.allPad(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomImages.userAvatar(
                    context,
                    height: 72.h,
                    width: 72.h,
                    borderLinearWidth: 3.5,
                    borderWhiteWidth: 3,
                  ),
                  12.w.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "William Roy",
                          style: context.labelLarge.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.primary,
                          ),
                        ),
                        5.h.verticalSpace,
                        Text(
                          subTitle,
                          style: context.bodySmall.copyWith(
                            color: subTitle.toLowerCase().contains('pending')
                                ? const Color(0XFFDF2623)
                                : const Color(0XFF00C21F),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            CustomTextButton(
              onTap: () =>
                  Navigator.pushNamed(context, RouteName.businessSingleChat),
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
        ),
      ),
    );
  }
}
