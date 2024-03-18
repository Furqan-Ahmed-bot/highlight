import 'package:highlight/model/job_model.dart';
import 'package:highlight/resources/global.dart';

class AthleteScheduleServices {
  Future<List<JobModel>> getScheduleJobs() async {
    try {
      await Future.delayed(const Duration(milliseconds:500 ));
      List<JobModel> scheduleJobs =  List.generate(3, (i) {
      final _scheduleJobs = {...G.demoJob};
      _scheduleJobs['id'] = i.toString();
      return JobModel.fromMap(_scheduleJobs);
    });
      return scheduleJobs;
    } catch (e) {
      throw Exception(e);
    }
  }
}




