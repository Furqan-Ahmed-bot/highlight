import 'package:highlight/model/job_model.dart';
import 'package:highlight/resources/global.dart';

class AthleteSavedJobServices {
  Future<List<JobModel>> getSavedJobs() async {
    try {
      await Future.delayed(const Duration(milliseconds:500 ));
    
    List<JobModel> savedJobs = List.generate(
        3,
        (i) => JobModel.fromMap(
          G.demoJob(
            id: i.toString(),
          ),
        ),
      );
      return savedJobs;
    } catch (e) {
      throw Exception(e);
    }
  }
}




