// ignore_for_file: avoid_print

// import 'package:firebase_storage/firebase_storage.dart';
import 'package:highlight/features/business/business_wallet/view/payment_intent.dart';
import 'package:highlight/resources/basic_export.dart';
import '../../../../repository/addfunds/add_funds_repository.dart';
import '../../../repository/chats/chats_repository.dart';
import '../../../repository/notifications/notification_repository.dart';
import '../state/notifications_state.dart';

class NotificationProvider extends StateNotifier<NotificationState> {
  final NotificationRepository repo;

  NotificationProvider({
    required this.repo,
  }) : super(NotificationState());
   int count = 0;
  increaseNotificaionCount(){
  
     count ++;
    print(count);
  
    state = state.copyWith(notificationcount: count);

    print('Count ${state.notificationcount}');
     
  }


  makecountzero(){
    count = 0;
     state = state.copyWith(notificationcount: 0);
  }

  Future<dynamic> getNotifications() async {
     state = state.copyWith(loading: true);
    await repo.getAllNotification().then((res) {
      G.Log(res);

      
      // Navigator.pop(context);
      final data = res["data"];

         state = state.copyWith(
        allNotifications: data,
        loading: false,
      );
      
      G.Log(data);
      return data;
    }).onError((error, stackTrace) {
       state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }
}

final StateNotifierProvider<NotificationProvider, NotificationState>
    notificationProvider =
    StateNotifierProvider<NotificationProvider, NotificationState>(
  (ref) => NotificationProvider(
    repo: NotificationRepository(),
  ),
);
