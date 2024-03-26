import 'package:highlight/features/athlete/athlete_home_fragment/view/athlete_home_search_view.dart';
import 'package:highlight/features/athlete/athlete_jobs/view/athlete_jobs_view.dart';
import 'package:highlight/features/athlete/athlete_profile/view/athlete_edit_profile_view.dart';
import 'package:highlight/features/athlete/athlete_business_profile/view/athlete_business_by_category_view.dart';
import 'package:highlight/features/athlete/athlete_business_profile/view/athlete_search_business_view.dart';
import 'package:highlight/features/athlete/athlete_wallet/view/athlete_add_bank_view.dart';
import 'package:highlight/features/athlete/athlete_wallet/view/athlete_bank_details_view.dart';
import 'package:highlight/features/athlete/athlete_wallet/view/athlete_my_wallet_view.dart';
import 'package:highlight/features/athlete/athlete_wallet/view/athlete_select_bank_view.dart';
import 'package:highlight/features/athlete/athlete_wallet/view/athlete_withdraw_view.dart';
import 'package:highlight/features/athlete/auth/view/athlete_sign_in_view.dart';
import 'package:highlight/features/athlete/auth/view/athlete_reset_password_view.dart';
import 'package:highlight/features/athlete/auth/view/athlete_create_profile_academic_info_view.dart';
import 'package:highlight/features/athlete/auth/view/athlete_create_profile_attachment_view.dart';
import 'package:highlight/features/athlete/auth/view/athlete_create_profile_personal_info_view.dart';
import 'package:highlight/features/athlete/auth/view/athlete_forgot_password_view.dart';
import 'package:highlight/features/athlete/auth/view/athlete_prelogin_view.dart';
import 'package:highlight/features/business/auth/view/business_create_profile_business_info_view.dart';
import 'package:highlight/features/business/auth/view/business_create_profile_personal_info_view.dart';
import 'package:highlight/features/business/auth/view/business_forgot_password_view.dart';
import 'package:highlight/features/business/auth/view/business_reset_password_view.dart';
import 'package:highlight/features/business/auth/view/business_signin_view.dart';
import 'package:highlight/features/athlete/auth/view/athlete_verification_view.dart';
import 'package:highlight/features/athlete/athlete_business_profile/view/business_profile_view.dart';
import 'package:highlight/features/athlete/athlete_business_profile/view/edit_business_profile_view.dart';
import 'package:highlight/features/athlete/athlete_business_profile/view/my_business_profile_view.dart';
import 'package:highlight/features/athlete/chat/view/group_chat_view.dart';
import 'package:highlight/features/athlete/chat/view/group_members_view.dart';
import 'package:highlight/features/athlete/chat/view/single_chat_view.dart';
import 'package:highlight/features/athlete/help_and_feedback/view/help_and_feedback_view.dart';
import 'package:highlight/features/athlete/home/view/athlete_main_home_view.dart';
import 'package:highlight/features/athlete/job/view/job_apply_view.dart';
import 'package:highlight/features/athlete/job/view/job_detail_view.dart';
import 'package:highlight/features/athlete/job/view/report_job_view.dart';
import 'package:highlight/features/business/auth/view/business_prelogin_view.dart';
import 'package:highlight/features/business/auth/view/business_free_subscription_plan_view.dart';
import 'package:highlight/features/business/auth/view/business_verification_view.dart';
import 'package:highlight/features/business/business_home_fragment/view/athlete_category_view.dart';
import 'package:highlight/features/business/business_home_fragment/view/search_athlete_view.dart';
import 'package:highlight/features/business/home/view/business_main_home_view.dart';
import 'package:highlight/features/business/payment/view/add_card_view.dart';
import 'package:highlight/features/business/payment/view/select_payment_method_view.dart';
import 'package:highlight/features/others/view/about_app_view.dart';
import 'package:highlight/features/others/view/notification_view.dart';
import 'package:highlight/features/others/view/terms_and_conditions_view.dart';
import 'package:highlight/features/others/view/privacy_policy_view.dart';
import 'package:highlight/features/athlete/athlete_settings/view/settings_view.dart';
import 'package:highlight/features/athlete/athlete_settings/view/tax_documents_view.dart';
import 'package:highlight/features/athlete/athlete_settings/view/update_password_view.dart';
import 'package:highlight/resources/basic_export.dart';

class Routes {
  static Route<MaterialPageRoute>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Splash
      case RouteName.splash:
        return pushTo(const SplashView());
      case RouteName.selectUser:
        return pushTo(const SelectUserView());

      // Athlete Auth
      case RouteName.athletePreLogin:
        return pushTo(const AthletePreloginView());
      case RouteName.athleteSignIn:
        return pushTo(const AhtleteSignInView());
      case RouteName.athleteVerification:
        return pushTo(AthleteVerificationView());
      case RouteName.athleteCreateProfilePersonalInfo:
        return pushTo(AthleteCreateProfilePersonalInfoView());
      case RouteName.athleteCreateProfileAcademicInfo:
        return pushTo(AthleteCreateProfileAcademicInfoView());
      case RouteName.athleteCreateProfileAttachment:
        return pushTo(AthleteCreateProfileAttachementView());
      case RouteName.athleteForgotPassword:
        return pushTo(const AthleteForgotPasswordView());
      case RouteName.athleteResetPassword:
        return pushTo(const AthleteResetPasswordView());

      // Athlete Main Home
      case RouteName.athleteMainHome:
        return pushTo(AthleteMainHomeView());

      // Athlete Home
      case RouteName.athleteHomeSearch:
        return pushTo(AthleteHomeSearchView());

      // Job
      case RouteName.jobDetail:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(
          JobDetailView(
            job: args?.data,
          ),
        );
      case RouteName.jobApply:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(
          JobApplyView(
            job: args?.data,
          ),
        );
      case RouteName.reportJob:
        return pushTo(const ReportJobView());

      // Other
      case RouteName.notifications:
        return pushTo(const NotificationsView());
      case RouteName.settings:
        return pushTo(const SettingsView());
      case RouteName.termsAndConditions:
        return pushTo(const TermAndConditionsView());
      case RouteName.privacyPolicy:
        return pushTo(const PrivacyPolicyView());
      case RouteName.aboutApp:
        return pushTo(const AboutAppView());
      case RouteName.updatePassword:
        return pushTo(const UpdatePasswordView());
      case RouteName.helpAndFeedback:
        return pushTo(HelpAndFeedbackView());
      case RouteName.taxDocument:
        return pushTo(TaxDocumentView());

      //Athlete jobs
      case RouteName.athleteJobs:
        return pushTo(AthleteJobsView());

      //Athlete Search business
      case RouteName.athleteSearchBusiness:
        return pushTo(const AthleteSearchBusinessView());
      case RouteName.athleteBusinessByCategory:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(AthleteBusinessByCategoryView(
          category: args?.data ?? '',
        ));

      //Athlete Wallet
      case RouteName.athleteBankDetail:
        return pushTo(const AthleteBankDetailsView());
      case RouteName.athleteAddBank:
        return pushTo(AthleteAddBankView());
      case RouteName.athleteMyWallet:
        return pushTo(const AthleteMyWalletView());
      case RouteName.athleteSelectBank:
        return pushTo(const AthleteSelectBankView());
      case RouteName.athleteWithdraw:
        return pushTo(const AthleteWithdrawView());

      //Athlete Profile
      case RouteName.athleteEditProfile:
        return pushTo(AthleteEditProfileView());

      // Business Profile
      case RouteName.showBusinessProfile:
        return pushTo(BusinessProfileView());
      case RouteName.myBusinessProfile:
        return pushTo(const MyBusinessProfileView());
      case RouteName.editBusinessProfile:
        return pushTo(const EditBusinessProfileView());

      // Chat
      case RouteName.singleChat:
        return pushTo(const SingleChatView());
      case RouteName.groupChat:
        return pushTo(const GroupChatView());
      case RouteName.groupMember:
        return pushTo(const GroupMemberView());

      // Business
      // > Auth
      case RouteName.businessPreLogin:
        return pushTo(const BusinessPreloginView());
      case RouteName.businessSignIn:
        return pushTo(const BusinessSignInView());
      case RouteName.businessforgotPassword:
        return pushTo(const BusinessForgotPasswordView());
      case RouteName.businessVerification:
        return pushTo(BusinessVerificationView());
      case RouteName.businessResetPassword:
        return pushTo(const BusinessResetPasswordView());
      case RouteName.businessCreateProfilePersonalInfo:
        return pushTo(BusinessCreateProfilePersonalInfoView());
      case RouteName.businessCreateProfileBusinessInfo:
        return pushTo(BusinessCreateProfileBusinessInfoView());
      case RouteName.businessFreeSubscriptionPlanView:
        return pushTo(const BusinessFreeSubscriptionPlanView());

      // > Payment
      case RouteName.businessSelectPayment:
        return pushTo(const BusinessSelectPaymentView());
      case RouteName.businessAddCard:
        return pushTo(BusinessAddCardView());

      // > Main Home
      case RouteName.businessMainHome:
        return pushTo(BusinessMainHomeView());

      // Business Home Fragment
      case RouteName.athleteCategory:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(AthleteCategoryView(
          category: args?.data ?? '',
        ));
      case RouteName.searchAthlete:
        return pushTo( SearchAthleteView());

      default:
        return pushTo(
          const Scaffold(
            body: Center(child: Text("No Route Defined")),
          ),
        );
    }
  }

  static Route<MaterialPageRoute<dynamic>>? pushTo(Widget screen) =>
      MaterialPageRoute(
        builder: (context) => screen,
      );
}
