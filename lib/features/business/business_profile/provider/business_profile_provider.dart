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
