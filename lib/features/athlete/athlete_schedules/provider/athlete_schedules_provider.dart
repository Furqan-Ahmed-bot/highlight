
import 'package:highlight/features/athlete/athlete_schedules/services/athlete_schedules_service.dart';
import 'package:highlight/resources/basic_export.dart';

final athleteScheduleServiceProvider = Provider<AthleteScheduleServices>(
  (ref) => AthleteScheduleServices(),
);

//Future Provider
FutureProvider? schelduleJobsProvider;