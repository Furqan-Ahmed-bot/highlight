// ignore_for_file: non_constant_identifier_names, use_build_context_synchronously

import 'dart:io';
import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/features/business/business_profile/state/business_profile_state.dart';
import 'package:highlight/repository/business/business_profile_repository.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessProfileProvider extends StateNotifier<BusinessProfileState> {
  final BuisnessProfileRepository repo;
  BaseApiServices apiServices = NetworkApiService();
  final StateNotifierProviderRef<BusinessProfileProvider, BusinessProfileState>
      ref;

  BusinessProfileProvider({required this.repo, required this.ref})
      : super(BusinessProfileState());

  void clearState() {
    state = BusinessProfileState();
  }

  void setDob(DateTime dob) {
    state = state.copyWith(dob: dob);
  }

  void setProfilePicture(File image) {
    state = state.copyWith(profilePicture: image);
  }

  void setIndustry(String industry) {
    state = state.copyWith(selectedIndustry: industry);
  }

  void addUser(Map<String, dynamic> userData) {
    state = state.copyWith(user: UserModel.fromMap(userData));
  }

  void addBusinessData(Map<String, dynamic> userData) {
    state = state.copyWith(user: UserModel.fromMap(userData));
  }

  void EditBussinessUniversityName(value) {
    state = state.copyWith(selectedUniversity: value.name);
    state = state.copyWith(selectedUniversityId: value.id);

    G.Log('Bussiness University value: ${state.selectedUniversityId}');
    G.Log('Bussiness University value: ${state.selectedUniversity}');
  }

  Future<void> createProfile(BuildContext context, data) async {
    Utils.loader(context);
    List<Future<void>> futures = [repo.uploadProfileInfo(data)];
    if (state.profilePicture != null) {
      futures.add(repo.uploadProfilePicture(state.profilePicture!));
    }

    await Future.wait(futures).then((value) {
      G.Log(value);
      Navigator.pop(context);
      Navigator.popAndPushNamed(
        context,
        RouteName.businessCreateProfileBusinessInfo,
      );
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

  Future<dynamic> uploadProfilePicture(context) async {
    final authController = ref.read(authStateProvider.notifier);

    try {
      final response = await apiServices.getPostMulitpartApiResponse(
        AppUrl.uploadProfilePicture,
        {},
        files: [state.profilePicture!],
        withHeader: true,
      );

      if (response['status']['success'] == true) {
        authController.getBusinessProfile(
            isProfileUpdated: true, context: context);
      }
      return response;
    } on Exception catch (e) {
      G.Log(e);
      rethrow;
    }
  }

  Future<void> uploadBusinessInfo(BuildContext context, data) async {
    Utils.loader(context);

    await repo.uploadBusinessInfo(data).then((value) {
      G.Log(value);
      Navigator.pushNamedAndRemoveUntil(
        context,
        RouteName.businessMainHome,
        (route) => false,
      );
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

  void selectUniversity(university) {
    if (university.isNotEmpty) {
      List<dynamic> filtereddata = state.allUniversities
          .where((item) =>
              item['name'].toLowerCase().contains(university.toLowerCase()))
          .toList();

      state = state.copyWith(filteredUniversityData: filtereddata);
    } else {
      // state.filteredUniversityData = state.allUniversitiesNames;
      state =
          state.copyWith(filteredUniversityData: state.allUniversitiesNames);
    }
    print('sports value ${state.filteredUniversityData}');
  }

  void selectUniversityName(value) {
    state = state.copyWith(selectedUniversity: value['name']);
    state = state.copyWith(selectedUniversityId: value['id']);

    print('sports value ${state.selectedUniversityId}');
  }

  Future<void> updateBusinessProfile(
      BuildContext context, data, isBusinessInfo) async {
    final authController = ref.read(authStateProvider.notifier);

    Utils.loader(context);

    await repo.editBusinessProfile(data, isBusinessInfo).then((value) {
      G.Log(value);
      authController.getBusinessProfile(
          isProfileUpdated: true, context: context);
    }).onError((error, stackTrace) {
      G.Log(error);
      Navigator.pop(context);
      Utils.errorSnack(
        context: context,
        message: error.toString(),
      );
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

  Future<void> getBussinessProfile() async {
    await repo.getBussinessProfile().then((res) {
      final data = res["data"];

      addBusinessData(data);
      G.Log(data);
    }).onError((error, stackTrace) {
      G.Log(error);
      throw error ?? Exception(AppStrings.somethingWentWrong);
    });
  }
}

final StateNotifierProvider<BusinessProfileProvider, BusinessProfileState>
    businessProfileProvider =
    StateNotifierProvider<BusinessProfileProvider, BusinessProfileState>(
  (ref) => BusinessProfileProvider(repo: BuisnessProfileRepository(), ref: ref),
);
