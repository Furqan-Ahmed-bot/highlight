import 'package:highlight/resources/basic_export.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.notifications,
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 0.055.sw),
        itemBuilder: (_, i) => CustomCard.notification(context),
        separatorBuilder: (_, i) => G.divider(context, h: 32.h),
        itemCount: 5,
      ),
    );
  }
}
