import 'package:highlight/resources/basic_export.dart';

class SingleChatView extends StatelessWidget {
  const SingleChatView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: 'Business ABC',
        titleColor: colors.primary,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 30.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
          color: colors.onPrimary,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, -6),
              blurRadius: 25,
              color: colors.surface.withOpacity(.12),
            )
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: 0.055.sw,
                  vertical: 0.032.sh,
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
                color: colors.onPrimary,
                boxShadow: [
                  BoxShadow(
                    color: colors.surface.withOpacity(0.06),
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
