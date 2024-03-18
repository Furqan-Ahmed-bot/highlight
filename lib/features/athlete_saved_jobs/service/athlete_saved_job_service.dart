import 'package:highlight/model/job_model.dart';
import 'package:highlight/resources/global.dart';

class AthleteSavedJobServices {
  Future<List<JobModel>> getSavedJobs() async {
    try {
      await Future.delayed(const Duration(milliseconds:500 ));
      List<JobModel> savedJobs =  List.generate(3, (i) {
      final _savedJobs = {...G.demoJob};
      _savedJobs['id'] = i.toString();
      return JobModel.fromMap(_savedJobs);
    });
      return savedJobs;
    } catch (e) {
      throw Exception(e);
    }
  }
}




