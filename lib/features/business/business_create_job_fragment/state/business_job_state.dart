import 'package:highlight/features/business/business_create_job_fragment/state/create_job_state.dart';

class BusinessJobState {
  bool isLoading;
  CreateJobState? createJobState;

  BusinessJobState({
    this.createJobState,
    this.isLoading = true,
  });

  BusinessJobState copyWith({
    bool? isLoading,
    CreateJobState? createJobState,
  }) {
    return BusinessJobState(
      isLoading: isLoading ?? this.isLoading,
      createJobState: createJobState ?? this.createJobState,
    );
  }
}
