import 'package:highlight/model/job_model.dart';
import 'package:highlight/resources/global.dart';

class AthleteScheduleServices {
  Future<List<JobModel>> getScheduleJobs() async {
    try {
      await Future.delayed(
        const Duration(
          milliseconds: 500,
        ),
      );
      List<JobModel> scheduleJobs = List.generate(
        3,
        (i) => JobModel.fromMap(
          G.demoJob(
            id: i.toString(),
          ),
        ),
      );
      return scheduleJobs;
    } catch (e) {
      throw Exception(e);
    }
  }
}
