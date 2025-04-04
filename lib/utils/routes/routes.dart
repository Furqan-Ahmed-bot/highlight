// ignore_for_file: prefer_const_constructors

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
import 'package:highlight/features/auth/view/sign_in_view.dart';
import 'package:highlight/features/auth/view/reset_password_view.dart';
import 'package:highlight/features/athlete/athlete_create_profile/view/athlete_create_profile_academic_info_view.dart';
import 'package:highlight/features/athlete/athlete_create_profile/view/athlete_create_profile_attachment_view.dart';
import 'package:highlight/features/athlete/athlete_create_profile/view/athlete_create_profile_personal_info_view.dart';
import 'package:highlight/features/auth/view/forgot_password_view.dart';
import 'package:highlight/features/auth/view/prelogin_view.dart';
import 'package:highlight/features/business/business_profile/view/business_create_profile_business_info_view.dart';
import 'package:highlight/features/business/business_profile/view/business_create_profile_personal_info_view.dart';
import 'package:highlight/features/auth/view/otp_verification_view.dart';
import 'package:highlight/features/athlete/athlete_business_profile/view/business_profile_view.dart';
import 'package:highlight/features/athlete/chat/view/athlete_group_chat_view.dart';
import 'package:highlight/features/athlete/chat/view/athlete_group_members_view.dart';
import 'package:highlight/features/athlete/chat/view/athlete_single_chat_view.dart';
import 'package:highlight/features/athlete/help_and_feedback/view/help_and_feedback_view.dart';
import 'package:highlight/features/athlete/home/view/athlete_main_home_view.dart';
import 'package:highlight/features/athlete/job/view/job_apply_view.dart';
import 'package:highlight/features/athlete/job/view/job_detail_view.dart';
import 'package:highlight/features/athlete/job/view/report_job_view.dart';
import 'package:highlight/features/business/business_profile/view/business_free_subscription_plan_view.dart';
import 'package:highlight/features/business/business_create_job_fragment/view/business_create_job_fragment.dart';
import 'package:highlight/features/business/business_create_job_fragment/view/business_draft_jobs_view.dart';
import 'package:highlight/features/business/business_create_job_fragment/view/business_edit_job_view.dart';
import 'package:highlight/features/business/business_home_fragment/view/athlete_category_view.dart';
import 'package:highlight/features/business/business_home_fragment/view/athlete_profile_view.dart';
import 'package:highlight/features/business/business_home_fragment/view/search_athlete_view.dart';
import 'package:highlight/features/business/business_jobs/view/business_job_applicants_view.dart';
import 'package:highlight/features/business/business_jobs/view/business_job_detail_view.dart';
import 'package:highlight/features/business/business_jobs/view/business_job_edit_view.dart';
import 'package:highlight/features/business/business_jobs/view/business_job_employees_view.dart';
import 'package:highlight/features/business/business_jobs/view/business_jobs_view.dart';
import 'package:highlight/features/business/business_jobs/view/employee_detail_view.dart';
import 'package:highlight/features/business/business_my_profile/view/business_buy_premium_view.dart';
import 'package:highlight/features/business/business_my_profile/view/business_my_profile_view.dart';
import 'package:highlight/features/business/business_my_profile/view/edit_business_info_view.dart';
import 'package:highlight/features/business/business_my_profile/view/edit_personal_info_view.dart';
import 'package:highlight/features/business/business_settings/view/business_settings_view.dart';
import 'package:highlight/features/business/business_settings/view/business_update_password_view.dart';
import 'package:highlight/features/business/business_subscription/view/business_my_subscription_view.dart';
import 'package:highlight/features/business/business_subscription/view/business_subscription_view.dart';
import 'package:highlight/features/business/business_wallet/view/business_add_bank_view.dart';
import 'package:highlight/features/business/business_wallet/view/business_add_funds_view.dart';
import 'package:highlight/features/business/business_wallet/view/business_my_wallet_view.dart';
import 'package:highlight/features/business/business_wallet/view/business_select_bank_view.dart';
import 'package:highlight/features/business/business_wallet/view/business_withdraw_view.dart';
import 'package:highlight/features/business/chat/view/business_create_group_view.dart';
import 'package:highlight/features/business/chat/view/business_edit_group_view.dart';
import 'package:highlight/features/business/chat/view/business_group_chat_view.dart';
import 'package:highlight/features/business/chat/view/business_group_members_view.dart';
import 'package:highlight/features/business/chat/view/business_set_schedule_view.dart';
import 'package:highlight/features/business/chat/view/business_single_chat_view.dart';
import 'package:highlight/features/business/chat/view/business_start_new_chat_view.dart';
import 'package:highlight/features/business/home/view/business_main_home_view.dart';
import 'package:highlight/features/business/payment/view/add_card_view.dart';
import 'package:highlight/features/business/payment/view/business_select_payment_method_view.dart';
import 'package:highlight/features/others/view/about_app_view.dart';
import 'package:highlight/features/others/view/notification_view.dart';
import 'package:highlight/features/others/view/terms_and_conditions_view.dart';
import 'package:highlight/features/others/view/privacy_policy_view.dart';
import 'package:highlight/features/athlete/athlete_settings/view/athlete_settings_view.dart';
import 'package:highlight/features/athlete/athlete_settings/view/tax_documents_view.dart';
import 'package:highlight/features/athlete/athlete_settings/view/athlete_update_password_view.dart';
import 'package:highlight/resources/basic_export.dart';

class Routes {
  static Route<MaterialPageRoute>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Splash
      case RouteName.splash:
        return pushTo(const SplashView());
      case RouteName.selectUser:
        return pushTo(const SelectUserView());

      // Auth
      case RouteName.preLogin:
        return pushTo(const PreloginView());
      case RouteName.signIn:
        return pushTo(SignInView());
      case RouteName.otpVerification:
        return pushTo(OtpVerificationView());
      case RouteName.athleteCreateProfilePersonalInfo:
        return pushTo(AthleteCreateProfilePersonalInfoView());
      case RouteName.athleteCreateProfileAcademicInfo:
        return pushTo(AthleteCreateProfileAcademicInfoView());
      case RouteName.athleteCreateProfileAttachment:
        return pushTo(AthleteCreateProfileAttachementView());
      case RouteName.forgotPassword:
        return pushTo(ForgotPasswordView());
      case RouteName.resetPassword:
        return pushTo(ResetPasswordView());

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
          JobDetailView(),
        );
      case RouteName.jobApply:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(
          JobApplyView(
            job: args?.data,
            jobstatus: args?.otherData,
          ),
        );
      case RouteName.reportJob:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(ReportJobView(
          jobId: args?.data,
        ));

      //Athlete Settings
      case RouteName.athleteSettings:
        return pushTo(const AthleteSettingsView());
      case RouteName.athleteUpdatePassword:
        return pushTo(AthleteUpdatePasswordView());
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

      //Athlete MY Profile
      case RouteName.athleteEditProfile:
        return pushTo(AthleteEditProfileView());

      // Business Profile

      case RouteName.showBusinessProfile:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(BusinessProfileView(
          bussinessinfo: args?.data ?? '',
        ));

      // Chat
      case RouteName.athleteSingleChat:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(AthleteSingleChatView(
          chatId: args?.data ?? '',
          username: args?.otherData,
        ));
      case RouteName.athleteGroupChat:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(AthleteGroupChatView(
          chatId: args?.data,
          groupName: args?.otherData,
        ));
      case RouteName.athleteGroupMember:
        final MyArguments? args = settings.arguments as MyArguments?;

        return pushTo(AthleteGroupMemberView(
          chatId: args?.data,
        ));

      // Business
      // > Auth
      case RouteName.businessCreateProfilePersonalInfo:
        return pushTo(BusinessCreateProfilePersonalInfoView());
      case RouteName.businessCreateProfileBusinessInfo:
        return pushTo(BusinessCreateProfileBusinessInfoView());
      case RouteName.businessFreeSubscriptionPlanView:
        return pushTo(const BusinessFreeSubscriptionPlanView());

      // > Payment
      case RouteName.businessSelectPayment:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(
          BusinessSelectPaymentView(
            paymentFor: args?.data,
          ),
        );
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
        return pushTo(SearchAthleteView());

      case RouteName.athleteProfile:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(AthleteProfileView(
          athleteid: args?.athleteid,
        ));

      // > Chat Fragment
      case RouteName.businessSingleChat:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(BusinessSingleChatView(
          atheletid: args?.data,
          username: args?.otherData,
        ));
      case RouteName.businessGroupChat:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(BusinessGroupChatView(chatId: args?.data, groupName: args?.otherData));
      case RouteName.businessGroupMember:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(BusinessGroupMemberView(chatId: args?.data));
      case RouteName.businessStartNewChat:
        return pushTo(const BusinessStartNewChatView());
      case RouteName.businessCreateGroupChat:
        return pushTo(BusinessCreateGroupChatView());
      case RouteName.businessEditGroupChat:
        return pushTo(BusinessEditGroupChatView());
      case RouteName.businessSetSchedule:
        return pushTo(BusinessSetScheduleView());

      // > Create Job Fragment
      case RouteName.businessCreateJob:
        return pushTo(BusinessCreateJobFragment());
      case RouteName.businessEditUnpostedJob:
        return pushTo(BusinessEditUnpostedJob());
      case RouteName.businessDraftJobs:
        return pushTo(BusinessDraftJobsView());

      // > Business Wallet
      case RouteName.businessAddFund:
        return pushTo(const BusinessAddFundView());
      case RouteName.businessWallet:
        return pushTo(const BusinessMyWalletView());
      case RouteName.businessSelectBank:
        return pushTo(const BusinessSelectBankView());
      case RouteName.businessAddBank:
        return pushTo(BusinessAddBankView());
      case RouteName.businessWithdraw:
        return pushTo(const BusinessWithdrawView());

      // > Business Jobs
      case RouteName.businessJobs:
        return pushTo(BusinessJobsView());
      case RouteName.businessEditPostedJob:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(BusinessEditPostedJob(
          jobdata: args?.data,
          jobisDarft: args?.otherData,
        ));
      case RouteName.businessJobDetail:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(
          BusinessJobDetailView(jobid: args?.data),
        );
      case RouteName.businessJobApplicants:
        return pushTo(BusinessJobApplicantsView());
      case RouteName.businessJobEmployees:
        return pushTo(BusinessJobEmployeesView());
      case RouteName.businessEmployeeDetail:
        final MyArguments? args = settings.arguments as MyArguments?;
        return pushTo(EmployeeDetailView(
          athleteid: args?.athleteid,
          jobstatus: args?.otherData,
        ));

      // > Business My Profile
      case RouteName.businessMyProfle:
        return pushTo(BusinessMyProfileView());
      case RouteName.editBusinessInfoView:
        return pushTo(EditBusinessInfoView());
      case RouteName.editPersonalInfoView:
        return pushTo(EditPersonalInfoView());
      case RouteName.businessBuyPremiumView:
        return pushTo(BusinessBuyPremiumView());

      //Business Settings
      case RouteName.businessSettings:
        return pushTo(const BusinessSettingsView());
      case RouteName.businessUpdatePassword:
        return pushTo(BusinessUpdatePasswordView());

      // Business Subscription
      case RouteName.businessMySubscription:
        return pushTo(const BusinessMySubscriptionView());
      case RouteName.businessSubscription:
        return pushTo(const BusinessSubscriptionView());

      // Other
      case RouteName.notifications:
        return pushTo(const NotificationsView());
      case RouteName.termsAndConditions:
        return pushTo(const TermAndConditionsView());
      case RouteName.privacyPolicy:
        return pushTo(const PrivacyPolicyView());
      case RouteName.aboutApp:
        return pushTo(const AboutAppView());
      case RouteName.helpAndFeedback:
        return pushTo(HelpAndFeedbackView());

      default:
        return pushTo(
          const Scaffold(
            body: Center(child: Text("No Route Defined")),
          ),
        );
    }
  }

  static Route<MaterialPageRoute<dynamic>>? pushTo(Widget screen) => MaterialPageRoute(
        builder: (context) => screen,
      );
}
