// ignore_for_file: constant_identifier_names

import 'package:highlight/resources/app_config.dart';

class AppUrl {
  // API token
  static String tempApiToken(t) => 'Bearer $t';

  // Auth URL's
  static const String register = '${AppConfig.baseUrl}users/auth/register';
  static const String forgotPassword = '${AppConfig.baseUrl}users/auth/forgot-password';
  static const String resetPassword = '${AppConfig.baseUrl}users/auth/reset-password';
  static const String resendOtp = '${AppConfig.baseUrl}users/auth/resend-otp';
  static const String verifyOtp = '${AppConfig.baseUrl}users/auth/verify-otp';
  static const String login = '${AppConfig.baseUrl}users/auth/login';
  static const String changepassword = '${AppConfig.baseUrl}users/auth/change-password';

  //Profile
  static const String myProfile = '${AppConfig.baseUrl}users/me';
  static const String uploadProfilePicture = '${AppConfig.baseUrl}users/me/upload-profile-picture';
  static const String uploadAttachment = '${AppConfig.baseUrl}users/me/upload-attachment';
  static const String uploadAcademicsInfo = '${AppConfig.baseUrl}users/me/athlete-info';
  static const String uploadBusinessInfo = '${AppConfig.baseUrl}users/me/business-info';
  static const String getAllSportCategories = '${AppConfig.baseUrl}sports';

  static const String getAllUniversities = '${AppConfig.baseUrl}universities';

  static const String uploadProfileImages = '${AppConfig.baseUrl}users/gallery';

  //busines

  static const String businessJob = '${AppConfig.baseUrl}jobs';
  static const String publishJob = '${AppConfig.baseUrl}jobs/publish';

  static const String geAllJobs = '${AppConfig.baseUrl}businesses/jobs';
  static const String geAllSports = '${AppConfig.baseUrl}sports';
  static const String geAllAthletes = '${AppConfig.baseUrl}athletes?take=3';
  static const String getNewAthletes = '${AppConfig.baseUrl}athletes?type=New&take=3';
  static const String getPopularAthletes = '${AppConfig.baseUrl}athletes?type=Popular&take=3';
  static const String getRegionalAthletes = '${AppConfig.baseUrl}athletes?type=Regional&take=3';
  static const String getUniversityAthletes = '${AppConfig.baseUrl}athletes?isUniversityAthlete=true&take=3';
  static const String AllAthletes = '${AppConfig.baseUrl}athletes';
  static const String AllNewAthletes = '${AppConfig.baseUrl}athletes?type=New';
  static const String AllUniversityAthletes = '${AppConfig.baseUrl}athletes?isUniversityAthlete=true';

  static const String AllPopularAthletes = '${AppConfig.baseUrl}athletes?type=Popular';
  static const String AllRegionalAthletes = '${AppConfig.baseUrl}athletes?type=Regional';
  static const String getAllBusinesses = '${AppConfig.baseUrl}businesses';
  static const String getFavoriteBusinesses = '${AppConfig.baseUrl}businesses?favorite=true';
  static const String getPremiumBusinesses = '${AppConfig.baseUrl}businesses?isPremium=true';
  static const String getSpecificBussinesJob = '${AppConfig.baseUrl}jobs?businessId';

  static const String uploadFeedBackImages = '${AppConfig.baseUrl}feedbacks/upload-picture';
  static const String createfeedback = '${AppConfig.baseUrl}feedbacks';

  // static const String geSingleAthlete = '${AppConfig.baseUrl}athletes/${27}}';
  static const String addFunds = '${AppConfig.baseUrl}users/wallet/deposit';
  static const String getFunds = '${AppConfig.baseUrl}users/wallet';
  static const String getJobs = '${AppConfig.baseUrl}jobs';
  static const String saveJob = '${AppConfig.baseUrl}athletes/saved-jobs';
  static const String deleteJob = '${AppConfig.baseUrl}jobs';

  static const String reportJob = '${AppConfig.baseUrl}jobs/report';

  static const String applyJob = '${AppConfig.baseUrl}athletes/applications';
  static const String hideJob = '${AppConfig.baseUrl}athletes/hidden-jobs';
  static const String getsavedJobs = '${AppConfig.baseUrl}athletes/saved-jobs';
  static const String getappliedJobs = '${AppConfig.baseUrl}athletes/applications';

  static const String getongoing = '${AppConfig.baseUrl}athletes/ongoing-jobs';
  static const String getclosedJobs = '${AppConfig.baseUrl}athletes/closed-jobs';
  static const String addBussinessToFavorite = '${AppConfig.baseUrl}athletes/favorite-business';
  static const String getJobsAlert = '${AppConfig.baseUrl}businesses/applications';
  static const String changeApplicationStatus = '${AppConfig.baseUrl}businesses/applications';

  //Stripe And Bank

  static const String stripeConnect = '${AppConfig.baseUrl}users/me/stripe/onboard';

  static const String addBank = '${AppConfig.baseUrl}users/banks';
  static const String getAllBanks = '${AppConfig.baseUrl}users/banks';
  static const String withdrawAmount = '${AppConfig.baseUrl}users/wallet/withdraw';

//Chats

  static const String getAllChats = '${AppConfig.baseUrl}chats?type=PRIVATE';
  static const String getAllGroups = '${AppConfig.baseUrl}chats?type=GROUP';
  static const String getAllGroupMembers = '${AppConfig.baseUrl}chats';
  static const String removeGroupMembers = '${AppConfig.baseUrl}chats';
  static const String createGroup = '${AppConfig.baseUrl}chats/group';
  static const String createChat = '${AppConfig.baseUrl}chats';
  static const String createChatRoom = '${AppConfig.baseUrl}chats/private';
  static const String createShedule = '${AppConfig.baseUrl}chats/schedules';

  //Notifications

  static const String allNotifications = '${AppConfig.baseUrl}users/notifications';
  //Notifications

  //Tax

  static const String uploadTax = '${AppConfig.baseUrl}users/tax/verification';

  // Settings

  static const String privacyPolicy = '${AppConfig.baseUrl}documentations/privacy-policy';

  static const String deleteAccount = '${AppConfig.baseUrl}users/me/delete-account';
}
