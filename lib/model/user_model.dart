import 'dart:convert';
import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final int id;
  final String fullName;
  final String? profilePicture;
  final String dateOfBirth;
  final String? gender;
  final String address;
  final String phoneNumber;
  final String? zoomId;
  final String role;
  final String loginMethod;
  final String? socialToken;
  final String email;
  final String stripeCustomerId;
  final String? stripeAccountId;
  final bool isEmailVerified;
  final bool isStripeVerified;
  final bool isProfileComplete;
  final bool hasUpdatedAthleteInfo;
  final bool hasUpdatedBusinessInfo;
  final String? fcmToken;
  final String createdAt;
  final String updatedAt;
  final UserBusinessInfo? businessInfo;
  final List<UserAthleticAchievement> userAthleticAchievements;
  final List<UserGalleryItem> userGallery;
  final UserMetrics? userMetrics;
  final int age;
  final double averageReceivedRating;

  const UserModel({
    required this.id,
    required this.fullName,
    this.profilePicture,
    required this.dateOfBirth,
    this.gender,
    required this.address,
    required this.phoneNumber,
    this.zoomId,
    required this.role,
    required this.loginMethod,
    this.socialToken,
    required this.email,
    required this.stripeCustomerId,
    this.stripeAccountId,
    required this.isEmailVerified,
    required this.isStripeVerified,
    required this.isProfileComplete,
    required this.hasUpdatedAthleteInfo,
    required this.hasUpdatedBusinessInfo,
    this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
    this.businessInfo,
    required this.userAthleticAchievements,
    required this.userGallery,
    this.userMetrics,
    required this.age,
    required this.averageReceivedRating,
  });

  @override
  List<Object?> get props => [
        id,
        fullName,
        profilePicture,
        dateOfBirth,
        gender,
        address,
        phoneNumber,
        zoomId,
        role,
        loginMethod,
        socialToken,
        email,
        stripeCustomerId,
        stripeAccountId,
        isEmailVerified,
        isStripeVerified,
        isProfileComplete,
        hasUpdatedAthleteInfo,
        hasUpdatedBusinessInfo,
        fcmToken,
        createdAt,
        updatedAt,
        businessInfo,
        userAthleticAchievements,
        userGallery,
        userMetrics,
        age,
        averageReceivedRating,
      ];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'profilePicture': profilePicture,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'address': address,
      'phoneNumber': phoneNumber,
      'zoomId': zoomId,
      'role': role,
      'loginMethod': loginMethod,
      'socialToken': socialToken,
      'email': email,
      'stripeCustomerId': stripeCustomerId,
      'stripeAccountId': stripeAccountId,
      'isEmailVerified': isEmailVerified,
      'isStripeVerified': isStripeVerified,
      'isProfileComplete': isProfileComplete,
      'hasUpdatedAthleteInfo': hasUpdatedAthleteInfo,
      'hasUpdatedBusinessInfo': hasUpdatedBusinessInfo,
      'fcmToken': fcmToken,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'businessInfo': businessInfo?.toMap(),
      'userAthleticAchievements': userAthleticAchievements.map((achievement) => achievement.toMap()).toList(),
      'userGallery': userGallery.map((galleryItem) => galleryItem.toMap()).toList(),
      'userMetrics': userMetrics?.toMap(),
      'age': age,
      'averageReceivedRating': averageReceivedRating,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as int,
      fullName: map['fullName'] as String,
      profilePicture: map['profilePicture'] as String?,
      dateOfBirth: map['dateOfBirth'] as String,
      gender: map['gender'] as String?,
      address: map['address'] as String,
      phoneNumber: map['phoneNumber'] as String,
      zoomId: map['zoomId'] as String?,
      role: map['role'] as String,
      loginMethod: map['loginMethod'] as String,
      socialToken: map['socialToken'] as String?,
      email: map['email'] as String,
      stripeCustomerId: map['stripeCustomerId'] as String,
      stripeAccountId: map['stripeAccountId'] as String?,
      isEmailVerified: map['isEmailVerified'] as bool,
      isStripeVerified: map['isStripeVerified'] as bool,
      isProfileComplete: map['isProfileComplete'] as bool,
      hasUpdatedAthleteInfo: map['hasUpdatedAthleteInfo'] as bool,
      hasUpdatedBusinessInfo: map['hasUpdatedBusinessInfo'] as bool,
      fcmToken: map['fcmToken'] as String?,
      createdAt: map['createdAt'] as String,
      updatedAt: map['updatedAt'] as String,
      businessInfo: map['BusinessInfo'] != null ? UserBusinessInfo.fromMap(map['BusinessInfo'] as Map<String, dynamic>) : null,
      userAthleticAchievements: List<UserAthleticAchievement>.from(
        map['UserAthleticAchievements']?.map((x) => UserAthleticAchievement.fromMap(x as Map<String, dynamic>)) ?? [],
      ),
      userGallery: List<UserGalleryItem>.from(
        map['UserGallery']?.map((x) => UserGalleryItem.fromMap(x as Map<String, dynamic>)) ?? [],
      ),
      userMetrics: map['UserMetrics'] != null ? UserMetrics.fromMap(map['UserMetrics'] as Map<String, dynamic>) : null,
      age: map['age'] as int,
      averageReceivedRating: (map['averageReceivedRating'] as num).toDouble(),
    );
  }
}

class UserMetrics extends Equatable {
  final int id;
  final int userId;
  final int planId;
  final int totalMonthlyPosts;
  final int remainingMonthlyPosts;
  final String startingTime;
  final String endingTime;
  final String createdAt;
  final String updatedAt;
  final Plan plan;

  const UserMetrics({
    required this.id,
    required this.userId,
    required this.planId,
    required this.totalMonthlyPosts,
    required this.remainingMonthlyPosts,
    required this.startingTime,
    required this.endingTime,
    required this.createdAt,
    required this.updatedAt,
    required this.plan,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        planId,
        totalMonthlyPosts,
        remainingMonthlyPosts,
        startingTime,
        endingTime,
        createdAt,
        updatedAt,
        plan,
      ];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'planId': planId,
      'totalMonthlyPosts': totalMonthlyPosts,
      'remainingMonthlyPosts': remainingMonthlyPosts,
      'startingTime': startingTime,
      'endingTime': endingTime,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'Plan': plan.toMap(),
    };
  }

  factory UserMetrics.fromMap(Map<String, dynamic> map) {
    return UserMetrics(
      id: map['id'] as int,
      userId: map['userId'] as int,
      planId: map['planId'] as int,
      totalMonthlyPosts: map['totalMonthlyPosts'] as int,
      remainingMonthlyPosts: map['remainingMonthlyPosts'] as int,
      startingTime: map['startingTime'] as String,
      endingTime: map['endingTime'] as String,
      createdAt: map['createdAt'] as String,
      updatedAt: map['updatedAt'] as String,
      plan: Plan.fromMap(map['Plan'] as Map<String, dynamic>),
    );
  }
}

class Plan extends Equatable {
  final int id;
  final String planType;

  final int fee;
  final int totalMonthlyPosts;
  final String directMessaging;
  final bool isPremium;
  final String createdAt;
  final String updatedAt;

  const Plan({
    required this.id,
    required this.planType,
    required this.fee,
    required this.totalMonthlyPosts,
    required this.directMessaging,
    required this.isPremium,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, fee, totalMonthlyPosts, directMessaging, isPremium, createdAt, updatedAt];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'planType': planType,
      'fee': fee,
      'totalMonthlyPosts': totalMonthlyPosts,
      'directMessaging': directMessaging,
      'isPremium': isPremium,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  factory Plan.fromMap(Map<String, dynamic> map) {
    return Plan(
      id: map['id'] as int,
      planType: map['planType'] as String,
      fee: map['fee'] as int,
      totalMonthlyPosts: map['totalMonthlyPosts'] as int,
      directMessaging: map['directMessaging'] as String,
      isPremium: map['isPremium'] as bool,
      createdAt: map['createdAt'] as String,
      updatedAt: map['updatedAt'] as String,
    );
  }
}

class UserBusinessInfo extends Equatable {
  final int id;
  final int userId;
  final String organizationName;
  final String industryType;
  final String founded;
  final String overview;
  final String phoneNumber;
  final String email;
  final String website;
  final String? address;
  final String? zoomId;
  final bool isPremium;
  final String createdAt;
  final String updatedAt;
  final University? university;

  const UserBusinessInfo({
    required this.id,
    required this.userId,
    required this.organizationName,
    required this.industryType,
    required this.founded,
    required this.overview,
    required this.phoneNumber,
    required this.email,
    required this.website,
    this.address,
    this.zoomId,
    required this.isPremium,
    required this.createdAt,
    required this.updatedAt,
    this.university,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        organizationName,
        industryType,
        founded,
        overview,
        phoneNumber,
        email,
        website,
        address,
        zoomId,
        isPremium,
        createdAt,
        updatedAt,
        university,
      ];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'organizationName': organizationName,
      'industryType': industryType,
      'founded': founded,
      'overview': overview,
      'phoneNumber': phoneNumber,
      'email': email,
      'website': website,
      'address': address,
      'zoomId': zoomId,
      'isPremiumForLifetime': isPremium,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'University': university?.toMap(),
    };
  }

  factory UserBusinessInfo.fromMap(Map<String, dynamic> map) {
    return UserBusinessInfo(
      id: map['id'] as int,
      userId: map['userId'] as int,
      organizationName: map['organizationName'] as String,
      industryType: map['industryType'] as String,
      founded: map['founded'] as String,
      overview: map['overview'] as String,
      phoneNumber: map['phoneNumber'] as String,
      email: map['email'] as String,
      website: map['website'] as String,
      address: map['address'] as String?,
      zoomId: map['zoomId'] as String?,
      isPremium: map['isPremiumForLifetime'] as bool,
      createdAt: map['createdAt'] as String,
      updatedAt: map['updatedAt'] as String,
      university: map['University'] != null ? University.fromMap(map['University'] as Map<String, dynamic>) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserBusinessInfo.fromJson(String source) => UserBusinessInfo.fromMap(json.decode(source) as Map<String, dynamic>);
}

class University extends Equatable {
  final int id;
  final String name;
  final String createdAt;

  const University({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, name, createdAt];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'createdAt': createdAt,
    };
  }

  factory University.fromMap(Map<String, dynamic> map) {
    return University(
      id: map['id'] as int,
      name: map['name'] as String,
      createdAt: map['createdAt'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory University.fromJson(String source) => University.fromMap(json.decode(source) as Map<String, dynamic>);
}

class UserAthleticAchievement extends Equatable {
  final int id;
  final int userId;
  final String gameName;
  final int medalCount;
  final String createdAt;
  final String updatedAt;

  const UserAthleticAchievement({
    required this.id,
    required this.userId,
    required this.gameName,
    required this.medalCount,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, userId, gameName, medalCount, createdAt, updatedAt];

  Map<String, dynamic> toMap() {
    return {'id': id, 'userId': userId, 'gameName': gameName, 'medalCount': medalCount, 'createdAt': createdAt, 'updatedAt': updatedAt};
  }

  factory UserAthleticAchievement.fromMap(Map<String, dynamic> map) {
    return UserAthleticAchievement(
      id: map['id'] as int,
      userId: map['userId'] as int,
      gameName: map['gameName'] as String,
      medalCount: map['medalCount'] as int,
      createdAt: map['createdAt'] as String,
      updatedAt: map['updatedAt'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserAthleticAchievement.fromJson(String source) => UserAthleticAchievement.fromMap(json.decode(source) as Map<String, dynamic>);
}

class UserGalleryItem extends Equatable {
  final int id;
  final String imageUrl;
  final String uploadedAt;

  const UserGalleryItem({
    required this.id,
    required this.imageUrl,
    required this.uploadedAt,
  });

  @override
  List<Object?> get props => [id, imageUrl, uploadedAt];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'path': imageUrl,
      'updatedAt': uploadedAt,
    };
  }

  factory UserGalleryItem.fromMap(Map<String, dynamic> map) {
    return UserGalleryItem(
      id: map['id'] as int,
      imageUrl: map['path'] as String,
      uploadedAt: map['updatedAt'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserGalleryItem.fromJson(String source) => UserGalleryItem.fromMap(json.decode(source) as Map<String, dynamic>);
}
