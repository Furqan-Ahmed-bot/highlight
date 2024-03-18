import 'package:highlight/model/job_model.dart';
import 'package:highlight/resources/global.dart';

class AthleteHomeServices {
  Future<List<JobModel>> getJobs() async {
    try {
      await Future.delayed(const Duration(milliseconds:500 ));
      List<JobModel> jobs =  List.generate(5, (i) {
      final _job = {...G.demoJob};
      _job['id'] = i.toString();
      return JobModel.fromMap(_job);
    });
      return jobs;
    } catch (e) {
      throw Exception(e);
    }
  }
}

