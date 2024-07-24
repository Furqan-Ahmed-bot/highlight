import 'package:highlight/features/business/business_create_job_fragment/state/create_job_state.dart';

class BusinessJobState {
  CreateJobState? createJobState;

  BusinessJobState({
    this.createJobState,
  });

  BusinessJobState copyWith({CreateJobState? createJobState}) {
    return BusinessJobState(
      createJobState: createJobState ?? this.createJobState,
    );
  }
}
