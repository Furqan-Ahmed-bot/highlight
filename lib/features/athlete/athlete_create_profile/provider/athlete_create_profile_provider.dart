// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'dart:io';
import 'package:highlight/features/athlete/athlete_create_profile/state/athlete_create_profile_state.dart';
import 'package:highlight/model/athelete_model.dart';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/repository/athlete/athlete_profile_repository.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteCreateProfileProvider
    extends StateNotifier<AthleteCreateProfileState> {
  final AthleteProfileRepository repo;
  AthleteCreateProfileProvider({required this.repo})
      : super(AthleteCreateProfileState());

  void setProfilePicture(File image) {
    state = state.copyWith(profilePicture: image);
  }

  void setDob(DateTime dob) {
    state = state.copyWith(dob: dob);
  }


   void addAtheleteData(Map<String, dynamic> userData) {
    state = state.copyWith(atheletedata: AthleteModel.fromJson(userData));
  }

  void setGender(String? gender) {
    if (gender != null && gender != state.gender) {
      state = state.copyWith(gender: gender);
      // G.Log(state.gender);
    }
  }

  void setSport(String? selectedSport) {
    if (selectedSport != null) {
      state = state.copyWith(selectedSport: selectedSport);
    }
  }

  void setSkillLevel(String? selectedSkillLevel) {
    if (selectedSkillLevel != null) {
      state = state.copyWith(selectedSkillLevel: selectedSkillLevel);
    }
  }

  void addAchievement({required String name, required String medals}) {
    List<AthleticAchievment> _achievement = [...state.achievements];
    _achievement.add(
      AthleticAchievment(
        medals: medals,
        name: name,
      ),
    );
    state = state.copyWith(achievements: _achievement);
  }

  void removeAchievement(int index) {
    List<AthleticAchievment> _achievement = [...state.achievements];
    _achievement.removeAt(index);
    state = state.copyWith(achievements: _achievement);
  }

  void addResume(File file) {
    state = state.copyWith(
      resume: file,
    );
  }

  void addCoverLetter(File file) {
    state = state.copyWith(
      coverLetter: file,
    );
  }

  void removeResume() {
    state = state.copyWith(
      resume: 'null',
    );
  }

  void removeCoverLetter() {
    state = state.copyWith(
      coverLetter: 'null',
    );
  }

  void addImages({
    required List<File?> files,
  }) {
    List<File?> _files = [...state.media];
    _files.addAll(files);
    state = state.copyWith(media: _files);
  }

  void removeImage({
    int? index,
  }) {
    if (index != null) {
      List<File?> _media = [...state.media];
      _media.removeAt(index);
      state = state.copyWith(media: _media);
    }
  }

  // Api Calling Functions

  Future<void> createProfile(BuildContext context, data) async {
    Utils.loader(context);
    List<Future<void>> futures = [repo.uploadProfileInfo(data)];
    // if (state.profilePicture != null) {
    //   futures.add(repo.uploadProfilePicture(state.profilePicture!));
    // }

    await Future.wait(futures).then((value) {
      G.Log(value);
      Navigator.pop(context);
      Navigator.popAndPushNamed(
          context, RouteName.athleteCreateProfileAcademicInfo);
      Utils.successBar(
        context: context,
        message: AppStrings.profileUpdatedSuccess,
      );
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }

  Future<void> uploadAcademicsInfo(BuildContext context, data) async {
    Utils.loader(context);
    if (state.achievements.isNotEmpty) {
      List<Map<String, dynamic>> achievements = [];
      for (var achievement in state.achievements) {
        achievements.add({
          "gameName": achievement.name,
          "medalCount": int.tryParse(achievement.medals)
        });
      }
      data['athleticAchievements'] = achievements;
    }

    List<Future<void>> uploadFilesfuture = [];
    // if (state.coverLetter != null) {
    //   uploadFilesfuture.add(repo.uploadProfilePicture(state.coverLetter!));
    // }
    // if (state.resume != null) {
    //   uploadFilesfuture.add(repo.uploadProfilePicture(state.resume!));
    // }

    await Future.wait(uploadFilesfuture).then((attachementsRes) async {
      G.Log(attachementsRes);
      G.Log(data);
      await repo.uploadAcademicsInfo(data).then((res) {
        G.Log(res);
        Navigator.pop(context);
        Navigator.popAndPushNamed(
            context, RouteName.athleteCreateProfileAttachment);
        Utils.successBar(
          context: context,
          message: AppStrings.profileUpdatedSuccess,
        );
      }).onError((error, stackTrace) => throw Exception(error));
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }


   Future<void> getUserProfile() async{
     await repo.getProfile().then((res) {
        final data = res["data"];

        
        addAtheleteData(data);
        G.Log(data);
       
      }).onError((error, stackTrace) {
        G.Log(error);
        throw error ?? Exception(AppStrings.somethingWentWrong);
      });
  } 

}

final StateNotifierProvider<AthleteCreateProfileProvider,
        AthleteCreateProfileState> athleteCreateProfileProvider =
    StateNotifierProvider<AthleteCreateProfileProvider,
        AthleteCreateProfileState>(
  (ref) => AthleteCreateProfileProvider(
    repo: AthleteProfileRepository(),
  ),
);
