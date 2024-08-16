import 'package:highlight/data/response/api_response.dart';

class JobAlertState {
  bool loading;
  List<dynamic> allJobAlerts;
  ApiResponse<dynamic>? jobAlertApi;
  JobAlertState({
    this.loading = false,
    this.allJobAlerts = const [],
    this.jobAlertApi ,
  });
  JobAlertState copyWith({
    bool? loading,
    List<dynamic>? allJobAlerts,
    ApiResponse<dynamic>? jobAlertApi,
  }) {
    return JobAlertState(
      jobAlertApi: jobAlertApi ?? this.jobAlertApi,
      loading: loading ?? this.loading,
      allJobAlerts: allJobAlerts ?? this.allJobAlerts,
    );
  }
}
