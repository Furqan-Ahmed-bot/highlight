import 'package:highlight/model/job_model.dart';
import 'package:highlight/resources/global.dart';

class AthleteHomeServices {
  Future<List<JobModel>> getJobs() async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      List<JobModel> jobs = List.generate(
        3,
        (i) => JobModel.fromMap(
          G.demoJob(
            id: i.toString(),
          ),
        ),
      );
      return jobs;
    } catch (e) {
      throw Exception(e);
    }
  }
}
