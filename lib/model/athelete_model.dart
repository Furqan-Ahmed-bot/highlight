import 'dart:convert';

// Define the main model class
class AthleteModel {
  final int id;
  final String fullName;
  final String? profilePicture;
  final DateTime dateOfBirth;
  final String gender;
  final String address;
  final String phoneNumber;
  final String? instagramUsername;
  final int? instagramFollowersCount;
  final String zoomId;
  final String role;
  final String loginMethod;
  final String? socialToken;
  final String email;
  final String stripeCustomerId;
  final String stripeAccountId;
  final bool isEmailVerified;
  final bool isStripeVerified;
  final bool isProfileComplete;
  final bool hasUpdatedAthleteInfo;
  final bool hasUpdatedBusinessInfo;
  final String? fcmToken;
  final DateTime createdAt;
  final DateTime updatedAt;
  final AthleteInfo athleteInfo;
  final BusinessInfo? businessInfo;
  final List<UserAthleticAchievement> userAthleticAchievements;
  final List<UserGalleryItem> userGallery;
  final int age;
  final double averageReceivedRating;  // New field added

  AthleteModel({
    required this.id,
    required this.fullName,
    this.profilePicture,
    required this.dateOfBirth,
    required this.gender,
    required this.address,
    required this.phoneNumber,
    this.instagramUsername,
    this.instagramFollowersCount,
    required this.zoomId,
    required this.role,
    required this.loginMethod,
    this.socialToken,
    required this.email,
    required this.stripeCustomerId,
    required this.stripeAccountId,
    required this.isEmailVerified,
    required this.isStripeVerified,
    required this.isProfileComplete,
    required this.hasUpdatedAthleteInfo,
    required this.hasUpdatedBusinessInfo,
    this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
    required this.athleteInfo,
    this.businessInfo,
    required this.userAthleticAchievements,
    required this.userGallery,
    required this.age,
    required this.averageReceivedRating,  // Ensure this is required if present in every API response
  });

  // Create a factory constructor to parse JSON into an AthleteModel object
  factory AthleteModel.fromJson(Map<String, dynamic> json) {
    return AthleteModel(
      id: json['id'],
      fullName: json['fullName'],
      profilePicture: json['profilePicture'],
      dateOfBirth: DateTime.parse(json['dateOfBirth']),
      gender: json['gender'],
      address: json['address'],
      phoneNumber: json['phoneNumber'],
      instagramUsername: json['instagramUsername'],
      instagramFollowersCount: json['instagramFollowersCount'],
      zoomId: json['zoomId'],
      role: json['role'],
      loginMethod: json['loginMethod'],
      socialToken: json['socialToken'],
      email: json['email'],
      stripeCustomerId: json['stripeCustomerId'],
      stripeAccountId: json['stripeAccountId'],
      isEmailVerified: json['isEmailVerified'],
      isStripeVerified: json['isStripeVerified'],
      isProfileComplete: json['isProfileComplete'],
      hasUpdatedAthleteInfo: json['hasUpdatedAthleteInfo'],
      hasUpdatedBusinessInfo: json['hasUpdatedBusinessInfo'],
      fcmToken: json['fcmToken'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      athleteInfo: AthleteInfo.fromJson(json['AthleteInfo']),
      businessInfo: json['BusinessInfo'] != null ? BusinessInfo.fromJson(json['BusinessInfo']) : null,
      userAthleticAchievements: (json['UserAthleticAchievements'] as List<dynamic>)
          .map((achievementJson) => UserAthleticAchievement.fromJson(achievementJson))
          .toList(),
      userGallery: (json['UserGallery'] as List<dynamic>)
          .map((galleryJson) => UserGalleryItem.fromJson(galleryJson))
          .toList(),
      age: json['age'],
      averageReceivedRating: (json['averageReceivedRating'] as num).toDouble(),  // Parse the new field
    );
  }

  // Convert the AthleteModel object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'profilePicture': profilePicture,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'gender': gender,
      'address': address,
      'phoneNumber': phoneNumber,
      'instagramUsername': instagramUsername,
      'instagramFollowersCount': instagramFollowersCount,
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
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'AthleteInfo': athleteInfo.toJson(),
      'BusinessInfo': businessInfo?.toJson(),
      'UserAthleticAchievements': userAthleticAchievements.map((e) => e.toJson()).toList(),
      'UserGallery': userGallery.map((e) => e.toJson()).toList(),
      'age': age,
      'averageReceivedRating': averageReceivedRating,  // Add new field to JSON
    };
  }
}

// Define the AthleteInfo class
class AthleteInfo {
  final int id;
  final int userId;
  final String instagramUsername;
  final String experience;
  final String schoolName;
  final String universityName;
  final int sportId;
  final String position;
  final String? attachment;
  final String? bio;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Sport sport;

  AthleteInfo({
    required this.id,
    required this.userId,
    required this.instagramUsername,
    required this.experience,
    required this.schoolName,
    required this.universityName,
    required this.sportId,
    required this.position,
    this.attachment,
    this.bio,
    required this.createdAt,
    required this.updatedAt,
    required this.sport,
  });

  // Create a factory constructor to parse JSON into an AthleteInfo object
  factory AthleteInfo.fromJson(Map<String, dynamic> json) {
    return AthleteInfo(
      id: json['id'],
      userId: json['userId'],
      instagramUsername: json['instagramUsername'],
      experience: json['experience'],
      schoolName: json['schoolName'],
      universityName: json['universityName'],
      sportId: json['sportId'],
      position: json['position'],
      attachment: json['attachment'],
      bio: json['bio'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
       sport: Sport.fromJson(json['Sport']),
    );
  }

  // Convert the AthleteInfo object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'instagramUsername': instagramUsername,
      'experience': experience,
      'schoolName': schoolName,
      'universityName': universityName,
      'sportId': sportId,
      'position': position,
      'attachment': attachment,
      'bio': bio,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
       'Sport': sport.toJson(),
    };
  }
}

class Sport {
  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;

  Sport({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  // Create a factory constructor to parse JSON into a Sport object
  factory Sport.fromJson(Map<String, dynamic> json) {
    return Sport(
      id: json['id'],
      name: json['name'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  // Convert the Sport object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

// Define the BusinessInfo class
class BusinessInfo {
  BusinessInfo();

  // Create a factory constructor to parse JSON into a BusinessInfo object
  factory BusinessInfo.fromJson(Map<String, dynamic> json) {
    return BusinessInfo();
  }

  // Convert the BusinessInfo object to JSON
  Map<String, dynamic> toJson() {
    return {};
  }
}

// Define the UserAthleticAchievement class
class UserAthleticAchievement {
  final int id;
  final int userId;
  final String gameName;
  final int medalCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserAthleticAchievement({
    required this.id,
    required this.userId,
    required this.gameName,
    required this.medalCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserAthleticAchievement.fromJson(Map<String, dynamic> json) {
    return UserAthleticAchievement(
      id: json['id'],
      userId: json['userId'],
      gameName: json['gameName'],
      medalCount: json['medalCount'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'gameName': gameName,
      'medalCount': medalCount,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

// Define the UserGalleryItem class
class UserGalleryItem {
  final int id;
  final int userId;
  final String path;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserGalleryItem({
    required this.id,
    required this.userId,
    required this.path,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserGalleryItem.fromJson(Map<String, dynamic> json) {
    return UserGalleryItem(
      id: json['id'],
      userId: json['userId'],
      path: json['path'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'path': path,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
