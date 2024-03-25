
import 'package:highlight/features/athlete/athlete_saved_jobs/service/athlete_saved_job_service.dart';
import 'package:highlight/resources/basic_export.dart';

final athleteSavedJobServiceProvider = Provider<AthleteSavedJobServices>(
  (ref) => AthleteSavedJobServices(),
);

//Future Provider
FutureProvider? savedJobsProvider;