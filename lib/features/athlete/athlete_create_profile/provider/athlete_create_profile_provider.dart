// ignore_for_file: no_leading_underscores_for_local_identifiers, unnecessary_brace_in_string_interps, avoid_print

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

  BaseApiServices apiServices = NetworkApiService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void clearState() {
    state = AthleteCreateProfileState();
  }

  void setLoading(bool value) {
    _isLoading = value;
    state = state.copyWith();
  }

  bool _isFeedbackCreate = false;
  bool get isFeedbackCreate => _isFeedbackCreate;
  void setFeedBackLoader(bool value) {
    _isFeedbackCreate = value;
    state = state.copyWith();
  }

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
  
   Future<dynamic> uploadProfilePicture(context) async {
    
    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        AppUrl.uploadProfilePicture,
        {},
        files: [state.profilePicture!],
        withHeader: true,
      );

      if (response['status']['success'] == true) {
        
      }
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }
  List<File?> currentImages = [];
  void addImages({
    required List<File?> files,
  }) {
    currentImages = [...state.media];
    // List<File?> _files = [...state.media];

    currentImages.addAll(files);
    List<String> paths = currentImages.map((image) => image!.path).toList();
    state = state.copyWith(media: currentImages);
    List images = [];
    if(state.imageList.isNotEmpty){
       images = [...state.imageList];

       if(images.contains(paths)){
        
       }
       else{
          images.addAll(paths);
       }
       
      //  images = [...paths];
           state = state.copyWith(imageList: images);
     
    }
    else{
       state = state.copyWith(imageList: paths);
    }
     print('Images ${images}');
  }

  void removeImage({
    int? index,
  }) {
    if (index != null) {
      print(state.imageList);
      List<File?> _media = [...state.media];
      List images = [...state.imageList];
      if(_media.isNotEmpty){
          _media.removeAt(index);
      }
      if(images.isNotEmpty){
          images.removeAt(index);
      }
      if(currentImages.isNotEmpty){
           currentImages.removeAt(index);
      }
    
      state = state.copyWith(media: _media);
      state  = state.copyWith(imageList: images);
      print('Images ${currentImages}');
    }
  }

  Future<void> uploadImagesSequentially(context) async {
    Utils.loader(context);

    for (var image in currentImages) {
      if (image != null) {
        try {
          bool success = await uploadImage('', image);
          if (!success) {
            break;
          }
        } catch (e) {
          G.Log(e);
          Navigator.pop(context);
        } finally {}
      }
    }
  }

  List urls = [];
  Future<bool> uploadImage(data, File file) async {
    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        AppUrl.uploadProfileImages, // Your backend API endpoint
        {},

        files: [file],
        key: "image",
        withHeader: true,
      );
      print(response);
      urls.add({'path': response['data']['Key']});
      print('Urls ${urls}');
      return response['status']['success'];
    } on Exception catch (e) {
      G.Log(e);

      return false;
    }
  }

  addUserProfileImages(Images){

     state = state.copyWith(imageList: Images);


     print('Images ${state.imageList}');
     
  }

  // Api Calling Functions

  Future<void> createProfile(BuildContext context, data) async {
    Utils.loader(context);
    List<Future<void>> futures = [repo.uploadProfileInfo(data)];
    if (state.profilePicture != null) {
      futures.add(uploadProfilePicture(context));
    }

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
    if (state.resume != null) {
      uploadFilesfuture.add(repo.uploadProfilePicture(state.resume!));
    }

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
        clearState();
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

  Future<dynamic> uploadBio(dynamic data, context) async {
    var bodydata = {
      'bio': data['bio'],
    };

    if (urls.isNotEmpty) {
      bodydata['gallery'] = urls;
    }
    setFeedBackLoader(true);
    try {
      final response = await apiServices.getPatchApiResponse(
        AppUrl.uploadAcademicsInfo,
        bodydata,
        withHeader: true,
      );

      if (response['status']['success'] == true) {
        setFeedBackLoader(false);
        // CustomDialog.successDialog(
        //   context,
        //   buttonText: AppStrings.goBack,
        //   subTitle: AppStrings.feedbackSubmitted,
        //   onTap: () => Navigator.popUntil(context, (route) => route.isFirst),
        // );
        Navigator.pushNamedAndRemoveUntil(
            context, RouteName.athleteMainHome, (route) => false);

        urls.clear();
      }
      return response;
    } on Exception catch (e) {
      urls.clear();

      setFeedBackLoader(true);
      G.Log(e);
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getUserProfile() async {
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
