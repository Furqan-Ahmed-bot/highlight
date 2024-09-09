

import 'package:highlight/data/response/api_response.dart';

class NotificationState {
  bool loading;
  List<dynamic> allNotifications;
  int notificationcount;

  NotificationState({
    this.loading = false,
    this.allNotifications = const [],
    this.notificationcount = 0
  });
  NotificationState copyWith({
    bool? loading,
    List<dynamic>? allNotifications,
    int? notificationcount
   
  }) {
    return NotificationState(
      loading: loading ?? this.loading,
      allNotifications: allNotifications ?? this.allNotifications,
      notificationcount: notificationcount ?? this.notificationcount
    );
  }
}
