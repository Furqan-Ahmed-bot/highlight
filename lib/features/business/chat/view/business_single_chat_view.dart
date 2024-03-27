import 'package:highlight/resources/basic_export.dart';

class BusinessSingleChatView extends StatelessWidget {
  const BusinessSingleChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: 'Business ABC',
        action: IconButton(
          onPressed: () {},
          style: IconButton.styleFrom(
            fixedSize: Size(38.w, 38.h),
            backgroundColor: context.onPrimary,
            foregroundColor: context.primary.withOpacity(0.8),
            shadowColor: context.primary.withOpacity(0.2),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                5.r,
              ),
            ),
          ),
          icon: SvgPicture.asset(
            AppAssets.svg.calendarBlue,
          ),
        ).horizontalPad(20.w),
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
            buildMessageUi(context),
            sendMessageTile(context),
          ],
        ),
      ),
    );
  }

  Widget buildMessageUi(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
          vertical: 0.032.sh,
        ),
        itemCount: 4,
        separatorBuilder: (_, i) => 16.h.verticalSpace,
        itemBuilder: (_, i) => i == 3
            ? CustomCard.meetingSchedule(context)
            : CustomCard.message(context, isMe: i > 1),
      ),
    );
  }

  Widget sendMessageTile(BuildContext context) {
    return Container(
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
    );
  }
}
