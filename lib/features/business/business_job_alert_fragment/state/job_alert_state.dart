import 'package:highlight/data/response/api_response.dart';

class JobAlertState {
  bool loading;
  List<dynamic> allJobAlerts;
   List<dynamic> specificJobAlerts;
  ApiResponse<dynamic>? jobAlertApi;
  JobAlertState({
    this.loading = false,
    this.allJobAlerts = const [],
    this.specificJobAlerts = const[],
    this.jobAlertApi ,
  });
  JobAlertState copyWith({
    bool? loading,
    List<dynamic>? allJobAlerts,
    List<dynamic>? specificJobAlerts,
    ApiResponse<dynamic>? jobAlertApi,
  }) {
    return JobAlertState(
      jobAlertApi: jobAlertApi ?? this.jobAlertApi,
      loading: loading ?? this.loading,
      allJobAlerts: allJobAlerts ?? this.allJobAlerts,
      specificJobAlerts: specificJobAlerts ?? this.specificJobAlerts
    );
  }
}
