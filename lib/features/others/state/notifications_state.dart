

import 'package:highlight/data/response/api_response.dart';

class NotificationState {
  bool loading;
  List<dynamic> allNotifications;

  NotificationState({
    this.loading = false,
    this.allNotifications = const [],
  });
  NotificationState copyWith({
    bool? loading,
    List<dynamic>? allNotifications,
   
  }) {
    return NotificationState(
      loading: loading ?? this.loading,
      allNotifications: allNotifications ?? this.allNotifications,
    
    );
  }
}
