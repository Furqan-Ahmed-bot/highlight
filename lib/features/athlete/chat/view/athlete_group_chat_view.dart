import 'package:highlight/resources/basic_export.dart';

class AthleteGroupChatView extends StatelessWidget {
  const AthleteGroupChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: 'Business ABC Job Group',
        titleColor: context.primary,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 30.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
          color: context.onPrimary,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, -6),
              blurRadius: 25,
              color: context.surface.withOpacity(.12),
            )
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 20.h,
                horizontal: 24.w,
              ),
              // height: 80.h,
              child: Column(
                children: [
                  SizedBox(
                    height: 30,
                    child: Row(
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              AppAssets.svg.groupChat,
                            ),
                            10.w.horizontalSpace,
                            Text(
                              AppStrings.groupMembers,
                              style: context.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () => Navigator.pushNamed(
                              context,
                              RouteName.athleteGroupMember,
                            ),
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: List.generate(
                                5,
                                (i) => Positioned(
                                  right: 15.w * i,
                                  child: CustomImages.userAvatar(
                                    context,
                                    height: 30.h,
                                    width: 30.w,
                                    borderLinearWidth: 0,
                                    borderWhiteWidth: 2,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    color: const Color(0xff9BA8BB),
                    height: 20.h,
                    thickness: 1,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: 0.055.sw,
                  vertical: 0.016.sh,
                ),
                itemCount: 4,
                separatorBuilder: (_, i) => 16.h.verticalSpace,
                itemBuilder: (_, i) => CustomCard.message(context, isMe: i > 1),
              ),
            ),
            Container(
              width: 1.sw,
              height: 103.h,
              decoration: BoxDecoration(
                color: context.onPrimary,
                boxShadow: [
                  BoxShadow(
                    color: context.surface.withOpacity(0.06),
                    offset: const Offset(0, -6),
                    blurRadius: 20,
                  ),
                ],
              ),
              padding: const EdgeInsets.all(23),
              child: ChatTextField(),
            ),
          ],
        ),
      ),
    );
  }
}
