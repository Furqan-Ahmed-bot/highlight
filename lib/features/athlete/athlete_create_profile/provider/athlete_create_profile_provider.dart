// ignore_for_file: no_leading_underscores_for_local_identifiers, unnecessary_brace_in_string_interps, avoid_print, non_constant_identifier_names, unused_local_variable

import 'dart:convert';
import 'dart:io';
import 'package:highlight/features/athlete/athlete_create_profile/state/athlete_create_profile_state.dart';
import 'package:highlight/model/athelete_model.dart';
import 'package:highlight/model/athletic_achievement_model.dart';
import 'package:highlight/repository/athlete/athlete_profile_repository.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../athlete_profile/view/athlete_edit_profile_view.dart';

List UniversitieName = [];
List UniversityIds = [];

class AthleteCreateProfileProvider extends StateNotifier<AthleteCreateProfileState> {
  final AthleteProfileRepository repo;
  AthleteCreateProfileProvider({required this.repo}) : super(AthleteCreateProfileState());

  BaseApiServices apiServices = NetworkApiService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void clearState() {
    state = AthleteCreateProfileState();
  }

  void setAchievments() {
    if (state.atheletedata?.userAthleticAchievements?.isNotEmpty ?? false) {
      state = state.copyWith(
        achievements: state.atheletedata!.userAthleticAchievements!
            .map(
              (e) => AthleticAchievment(
                medals: e.medalCount.toString(),
                name: e.gameName.toString(),
              ),
            )
            .toList(),
      );
    } else {
      state = state.copyWith(achievements: []);
    }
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
      for (var i = 0; i < state.allSports.length; i++) {
        if (state.allSports[i]['name'] == selectedSport) {
          state = state.copyWith(selectedSportId: state.allSports[i]['id']);
          state = state.copyWith(selectedSport: state.allSports[i]['name']);
        }
      }
      print('sports value ${state.selectedSportId}');
    }
  }

  void selectUniversity(university) {
    if (university.isNotEmpty) {
      List<dynamic> filtereddata = state.allUniversities.where((item) => item['name'].toLowerCase().contains(university.toLowerCase())).toList();

      state = state.copyWith(filteredUniversityData: filtereddata);
    } else {
      // state.filteredUniversityData = state.allUniversitiesNames;
      state = state.copyWith(filteredUniversityData: state.allUniversitiesNames);
    }
    print('sports value ${state.filteredUniversityData}');
  }

  void selectUniversityName(value) {
    state = state.copyWith(selectedUniversity: value['name']);
    state = state.copyWith(selectedUniversityId: value['id']);

    print('sports value ${state.selectedUniversityId}');
  }

  void EditUniversityName(value) {
    state = state.copyWith(selectedUniversity: value.name);
    state = state.copyWith(selectedUniversityId: value.id);

    print('sports value ${state.selectedUniversityId}');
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

  Future<dynamic> uploadProfilePicture(context, {isEditProfile}) async {
    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        AppUrl.uploadProfilePicture,
        {},
        files: [state.profilePicture!],
        withHeader: true,
      );

      if (response['status']['success'] == true) {
        G.Log('Profile Uploaded Successfully');
        if (isEditProfile) {
          getUserProfile();
        }
      }
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<dynamic> updateGallery(context, {isEditProfile}) async {
    Map<String, String> dataa = {};

    // Check if the 'ids' list is not empty before adding 'deleteItems' to the map
    if (ids.isNotEmpty) {
      dataa['deleteItems'] = ids.join(',');
    }
    try {
      final response = await apiServices.getPatchMulitpartApiResponse(
        AppUrl.uploadProfileImages,
        dataa,
        files: addeddImages,
        withHeader: true,
        key: 'images',
      );

      if (response['status']['success'] == true) {
        G.Log('Profile Uploaded Successfully');
        if (isEditProfile) {
          getUserProfile();
          addeddImages.clear();
          ids.clear();
        }
      }
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  List<File> addeddImages = [];
  List<File?> currentImages = [];

  void addImages({
    required List<File?> files,
  }) {
    // Loop through the list of files and add them to addeddImages
    for (var file in files) {
      if (file != null) {
        addeddImages.add(file);
      }
    }

    print('Added Images: ${addeddImages}');

    // Update currentImages with existing media files
    currentImages = [...state.media];

    // Add the new files to the currentImages list
    currentImages.addAll(files.where((file) => file != null));

    // Convert the File objects to their paths
    List<String> paths = currentImages.where((image) => image != null).map((image) => image!.path).toList();

    // Update the state with the new media list
    state = state.copyWith(media: currentImages);

    // Initialize the imageList
    List<String> images = [...state.imageList];

    // Get the last path from the list of paths
    String lastPath = paths.last;

    // Check if imageList already contains the last path
    if (!images.contains(lastPath)) {
      // Add the last path to imageList
      images.add(lastPath);
    }

    // Update the state with the new imageList
    state = state.copyWith(imageList: images);

    print('Images: $images');
  }

  void removeImage({
    int? index,
  }) {
    if (index != null) {
      List<File?> _media = [...state.media];
      List images = [...state.imageList];

      if (_media.isNotEmpty && index < _media.length) {
        _media.removeAt(index);
      }

      if (images.isNotEmpty && index < images.length) {
        images.removeAt(index);
      }

      if (currentImages.isNotEmpty && index < currentImages.length) {
        currentImages.removeAt(index);
      }

      state = state.copyWith(media: _media, imageList: images);

      print('Updated Images: $currentImages');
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

  addUserProfileImages(Images) {
    state = state.copyWith(imageList: Images);

    print('Images ${state.imageList}');
  }

  // Api Calling Functions

  Future<void> createProfile(BuildContext context, data) async {
    Utils.loader(context);
    List<Future<void>> futures = [repo.uploadProfileInfo(data)];
    if (state.profilePicture != null) {
      futures.add(uploadProfilePicture(context, isEditProfile: false));
    }

    await Future.wait(futures).then((value) {
      G.Log(value);
      Navigator.pop(context);
      Navigator.popAndPushNamed(context, RouteName.athleteCreateProfileAcademicInfo);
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

  Future updateAthleteProfile(BuildContext context, data) async {
    Utils.loader(context);
    await repo.editProfile(data).then((value) {
      G.Log(value);

      //  getUserProfile();
      //  Navigator.pop(context);
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
    });
  }

  updateAthleteInfo(BuildContext context, data) async {
    // Utils.loader(context);
    await repo.editInfo(data).then((value) {
      G.Log(value);

      getUserProfile();
      Navigator.pop(context);
      Navigator.pop(context);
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
        achievements.add({"gameName": achievement.name, "medalCount": int.tryParse(achievement.medals)});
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
        Navigator.popAndPushNamed(context, RouteName.athleteCreateProfileAttachment);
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
        Navigator.pushNamedAndRemoveUntil(context, RouteName.athleteMainHome, (route) => false);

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

  Future<void> getAllSportCategories() async {
    await repo.getAllSportCategories().then((res) {
      List<String> allSportName = [];
      final data = res["data"];

      for (var i = 0; i < data.length; i++) {
        allSportName.add(data[i]['name']);
      }

      state = state.copyWith(allSports: res['data']);
      state = state.copyWith(allSportNames: allSportName);

      G.Log(data);
    }).onError((error, stackTrace) {
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  Future<void> getAllUniversities() async {
    state = state.copyWith(loading: true);
    await repo.getAllUniversities().then((res) {
      List<String> allUniversitytName = [];
      final data = res["data"];

      for (var i = 0; i < data.length; i++) {
        allUniversitytName.add(data[i]['name']);
      }

      state = state.copyWith(allUniversities: res['data']);
      state = state.copyWith(allUniversitiesNames: allUniversitytName);
      state = state.copyWith(filteredUniversityData: res['data']);

      state = state.copyWith(loading: false);

      G.Log(data);
    }).onError((error, stackTrace) {
      state = state.copyWith(loading: false);
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }

  // selectedUniversities(value) {
  //   if (!UniversitieName.contains(value)) {
  //      UniversitieName.add(value);
  //     UniversityIds.add(value['id']);
  //     state = state.copyWith(selectedUniversities: UniversitieName);

  //   } else {
  //      UniversitieName.remove(value);
  //     UniversityIds.remove(value['id']);
  //     state = state.copyWith(selectedUniversities: UniversitieName);

  //   }
  // }

  void selectedUniversities(Map<String, dynamic> value) {
    if (!UniversitieName.any((uni) => uni['id'] == value['id'])) {
      UniversitieName.add(value);
      UniversityIds.add(value['id']);
      state = state.copyWith(selectedUniversities: List.from(UniversitieName));
    }
  }

  void selectSingleUniversity(Map<String, dynamic> value) {
    // Check if the university is not already in the list (by ID)
    if (UniversitieName.isEmpty || !UniversitieName.any((uni) => uni['id'] == value['id'])) {
      // Clear previous selection (if any) and add the new university
      UniversitieName.clear();
      UniversityIds.clear();

      UniversitieName.add(value);
      UniversityIds.add(value['id']);

      // Update the state with the new single selection
      state = state.copyWith(selectedUniversities: List.from(UniversitieName));
    }

    print('Currently selected university: ${UniversitieName}');
  }

  void removeSelectedUniversitites(value) {
    UniversitieName.remove(value);
    UniversityIds.remove(value['id']);
    state = state.copyWith(selectedUniversities: UniversitieName);
  }

  clearList() {
    UniversitieName.clear();
    UniversityIds.clear();
    state = state.copyWith(selectedUniversities: []);
  }

  editUniversities(data) {
    for (var i = 0; i < data.length; i++) {
      // dummy.add(data[i]['University']);
      UniversitieName.add(data[i]['University']);
      UniversityIds.add(data[i]['University']['id']);
    }
    state = state.copyWith(selectedUniversities: UniversitieName);
  }
}

final StateNotifierProvider<AthleteCreateProfileProvider, AthleteCreateProfileState> athleteCreateProfileProvider =
    StateNotifierProvider<AthleteCreateProfileProvider, AthleteCreateProfileState>(
  (ref) => AthleteCreateProfileProvider(
    repo: AthleteProfileRepository(),
  ),
);
