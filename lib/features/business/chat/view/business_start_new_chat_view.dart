import 'package:highlight/resources/basic_export.dart';

class BusinessStartNewChatView extends StatelessWidget {
  const BusinessStartNewChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.startNewChat,
        titleColor: context.primary,
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 30.h,
        ),
        itemCount: 15,
        separatorBuilder: (_, i) => Divider(
          color: const Color(0xff9BA8BB),
          height: 20.h,
        ),
        itemBuilder: (_, i) => contactTile(context),
      ),
    );
  }

  Widget contactTile(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.popAndPushNamed(
        context,
        RouteName.businessSingleChat,
      ),
      child: Row(
        children: [
          CustomImages.userAvatar(
            context,
            height: 60.h,
            width: 60.w,
            borderLinearWidth: 4,
            borderWhiteWidth: 1.5,
          ),
          16.w.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Jane Cooper',
                style: context.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              7.h.verticalSpace,
              Text(
                '23, Male, New York',
                style: context.bodySmall.copyWith(
                  color: context.outline,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
