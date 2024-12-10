// ignore_for_file: equal_keys_in_map, unnecessary_brace_in_string_interps, non_constant_identifier_names, prefer_null_aware_operators, use_build_context_synchronously, unused_local_variable

import 'dart:convert';
import 'dart:io';

import 'package:highlight/data/response/api_response.dart';
import 'package:highlight/features/business/business_create_job_fragment/state/business_job_state.dart';
import 'package:highlight/features/business/business_create_job_fragment/state/create_job_state.dart';
import 'package:highlight/repository/business/business_job_repository.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/athlete_create_profile/provider/athlete_create_profile_provider.dart';
import '../../../auth/provider/auth_provider.dart';

class BusinessJobProvider extends StateNotifier<BusinessJobState> {
  final StateNotifierProviderRef<BusinessJobProvider, BusinessJobState> ref;
  final BuisnessJobRepository repo;
  BusinessJobProvider({
    required this.repo,
    required this.ref,
  }) : super(BusinessJobState());

  initCreateState({
    String? title,
    String? desc,
    String? qualification,
    String? salary,
  }) {
    state = state.copyWith(
      createJobState: CreateJobState(
        titleController: TextEditingController(
          text: title,
        ),
        descriptionController: TextEditingController(text: desc),
        qualificationController: TextEditingController(text: qualification),
        salaryController: TextEditingController(text: salary),
      ),
    );
  }

  disposeCreateState() {
    state = BusinessJobState();
  }

  updateSportTag(String? sportTag, [String? sportTagId]) {
    state = state.copyWith(
      createJobState: state.createJobState?.copyWith(
        sportTag: sportTag,
        sportTagId: sportTagId,
      ),
    );
  }

  updateJobTypeTag(String? jobTypeTag, String? jobTypeTagValue) {
    state = state.copyWith(
      createJobState: state.createJobState?.copyWith(jobTypeTag: jobTypeTag, jobTypeTagValue: jobTypeTagValue),
    );
  }

  updateImage(File? image) {
    state = state.copyWith(
      createJobState: state.createJobState?.copyWith(
        image: image,
      ),
    );
  }

  void setChecked(bool value) {
    state = state.copyWith(
      createJobState: state.createJobState!.copyWith(
        isUniversityAthlete: value,
        // forSingleUniversity: !value, // Ensure the other one is false
      ),
    );
  }

  void forSingleUniversity(bool value) {
    state = state.copyWith(
      createJobState: state.createJobState!.copyWith(
        forSingleUniversity: value,
        // isUniversityAthlete: !value, // Ensure the other one is false
      ),
    );
  }

  validation(context, {is_draft}) {
    if (state.createJobState!.sportTag == null) {
      Utils.errorSnack(context: context, message: 'Please Select Sport');
    } else if (state.createJobState!.jobTypeTag == null) {
      Utils.errorSnack(context: context, message: 'Please Select JobType');
    }
    // else if (state.createJobState!.image == null) {
    //   Utils.errorSnack(context: context, message: 'Please Upload Image');
    // }
    else if (state.createJobState!.forSingleUniversity == true) {
      if (UniversityIds.isEmpty) {
        Utils.errorSnack(context: context, message: 'Please Select University');
      } else {
        createJob(context, is_draft: is_draft);
      }
    } else {
      createJob(context, is_draft: is_draft);
    }
  }

  /// Api Functions
  Future<void> createJob(BuildContext context, {is_draft}) async {
    final authController = ref.read(authStateProvider.notifier);

    Utils.loader(context);

    final data = {
      "title": state.createJobState!.titleController.text.trim(),
      "description": state.createJobState!.descriptionController.text.trim(),
      "salary": state.createJobState!.salaryController.text.trim(),
      "sportId": state.createJobState!.sportTagId.toString(),
      "type": state.createJobState!.jobTypeTagValue.toString(),
      "forAllUniversities": state.createJobState!.isUniversityAthlete.toString(),
      "forSpecificUniversities": state.createJobState!.forSingleUniversity.toString(),
    };

    if (state.createJobState!.forSingleUniversity == true) {
      data['targetedUniversities'] = UniversityIds.join(',');
    }
    await repo.createjob(data, state.createJobState!.image!, is_draft: is_draft).then((res) {
      UniversitieName.clear();
      UniversityIds.clear();
      G.Log(res);

      Navigator.pop(context);
      Navigator.pop(context);
      authController.getBusinessProfile(isProfileUpdated: false, context: context);
      Utils.successBar(context: context, message: is_draft ? 'Job Saved to Draft Successfully' : 'Jobs Created Successfully');
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<void> editJob(BuildContext context, jobid, isDraft) async {
    Utils.loader(context);

    final data = {
      "title": state.createJobState!.titleController.text.trim(),
      "description": state.createJobState!.descriptionController.text.trim(),
      "sportId": state.createJobState!.sportTagId.toString(),
      "type": state.createJobState!.jobTypeTagValue.toString(),
      "forAllUniversities": state.createJobState!.isUniversityAthlete.toString(),
      "forSpecificUniversities": state.createJobState!.forSingleUniversity.toString(),
      // "targetedUniversities": UniversityIds.join(',')

      // 'requiredQualification': json.encode([
      //   state.createJobState!.qualificationController.text.trim(),
      //   // state.createJobState!.qualificationController.text.trim(),
      // ])
    };

    if (state.createJobState!.forSingleUniversity == true) {
      data['targetedUniversities'] = UniversityIds.join(',');
    }
    if (isDraft == true) {
      data['salary'] = state.createJobState!.salaryController.text.trim();
    }
    await repo.editjob(data, jobid, state.createJobState!.image == null ? null : state.createJobState!.image!).then((res) {
      UniversitieName.clear();
      UniversityIds.clear();
      G.Log(res);
      if (isDraft == true) {
        Navigator.pop(context);
        Navigator.pop(context);
      } else {
        Navigator.pop(context);
        Navigator.pop(context);
        Navigator.pop(context);
        Navigator.pop(context);
      }

      Utils.successBar(context: context, message: 'Jobs Edit Successfully');
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: 'No Field Should be Empty',
      );
    });
  }

  Future<void> publishJob(BuildContext context, jobId) async {
    Utils.loader(context);

    final data = {
      "jobId": jobId,
    };

    if (state.createJobState!.forSingleUniversity == true) {
      data['targetedUniversities'] = UniversityIds.join(',');
    }
    await repo
        .publishjob(
      data,
    )
        .then((res) {
      UniversitieName.clear();
      UniversityIds.clear();
      G.Log(res);
      Navigator.pop(context);
      Navigator.pop(context);
      Navigator.pop(context);

      Utils.successBar(context: context, message: 'Job Publish Successfully');
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  Future<dynamic> getAllJobs() async => await repo.getAllJobs().then((res) {
        G.Log(res);
        // Navigator.pop(context);
        final data = res["data"] as Map<String, dynamic>;
        G.Log(data);
        return data;
      }).onError((error, stackTrace) {
        G.Log(error);
        throw error ?? Exception(AppStrings.somethingWentWrong);
      });

  Future<void> deleteJob(jobId, context) async {
    Utils.loader(context);

    await repo.deleteJob(jobId).then((res) {
      G.Log(res);
      Navigator.pop(context);
      Navigator.pop(context);
      Navigator.pop(context);
      Utils.successBar(context: context, message: 'Job Deleted Successfully');
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: AppStrings.somethingWentWrong,
      );
    });
  }

  // Future<void> getJobById(jobId, context) async {
  //   state = state.copyWith(
  //     isLoading: true,
  //     // createJobState: state.createJobState?.copyWith(
  //     //   isLoading: true,
  //     // ),
  //   );
  //   await repo.getJobById(jobId).then((res) {
  //     state = state.copyWith(
  //       isLoading: false,
  //       createJobState: state.createJobState?.copyWith(
  //         jobsData: res['data'],
  //       ),
  //     );
  //   }).onError((error, stackTrace) {
  //     state = state.copyWith(
  //       isLoading: false,
  //       createJobState: state.createJobState?.copyWith(
  //         isLoading: false,
  //       ),
  //     );
  //     G.Log(error);
  //     Navigator.pop(context);
  //     Utils.errorSnack(
  //       context: context,
  //       message: AppStrings.somethingWentWrong,
  //     );
  //   });
  // }
  Future<void> getJobById(jobId) async => await repo.getJobById(jobId).then((res) {
        G.Log("res $res");
        final dynamic job = res['data']['job'];
        if (job != null) {
          return job;
        } else {
          throw Exception('Job not found');
        }
      }).onError((error, stackTrace) {
        G.Log(error);
        throw error is Exception ? error : Exception(error.toString());
      });
}

final StateNotifierProvider<BusinessJobProvider, BusinessJobState> businessJobProvider =
    StateNotifierProvider<BusinessJobProvider, BusinessJobState>((ref) => BusinessJobProvider(
          ref: ref,
          repo: BuisnessJobRepository(),
        ));

final AutoDisposeFutureProvider<dynamic> jobsFutureProvider =
    AutoDisposeFutureProvider<dynamic>((ref) => ref.read(businessJobProvider.notifier).getAllJobs());

final AutoDisposeFutureProvider<dynamic> jobsidFutureProvider =
    AutoDisposeFutureProvider<dynamic>((ref) => ref.read(businessJobProvider.notifier).getJobById(jobid));
