import 'package:highlight/features/others/provider/notification_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteNotificationsView extends ConsumerStatefulWidget {
  const AthleteNotificationsView({super.key});

  @override
  ConsumerState<AthleteNotificationsView> createState() => _AthleteNotificationsViewState();
}

class _AthleteNotificationsViewState extends ConsumerState<AthleteNotificationsView> {
   
    
  
    
  @override
  void initState() {

    Future.microtask((){
        ref.read(notificationProvider.notifier).getNotifications();
    });
   
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
     final notificationState = ref.watch(notificationProvider);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.notifications,
      ),
      body:
       notificationState.loading?
       Utils.spinkit:
       ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 0.055.sw),
        itemBuilder: (_, i) => CustomCard.notification(context , notificationState.allNotifications[i]),
        separatorBuilder: (_, i) => G.divider(context, h: 32.h),
        itemCount: notificationState.allNotifications.length,
      ),
    );
  }
}
