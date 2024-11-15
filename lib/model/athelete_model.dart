class AthleteModel {
  int? id;
  String? fullName;
  String? profilePicture;
  String? dateOfBirth;
  String? gender;
  String? address;
  String? phoneNumber;
  String? zoomId;
  String? role;
  String? loginMethod;
  String? socialToken;
  String? email;
  String? stripeCustomerId;
  String? stripeAccountId;
  bool? isEmailVerified;
  bool? isStripeVerified;
  bool? isProfileComplete;
  bool? hasUpdatedAthleteInfo;
  bool? hasUpdatedBusinessInfo;
  String? fcmToken;
  String? createdAt;
  String? updatedAt;
  AthleteInfo? athleteInfo;
  dynamic businessInfo;
  List<UserAthleticAchievements>? userAthleticAchievements;
  List<UserGallery>? userGallery;
  int? age;
  int? averageReceivedRating;

  AthleteModel(
      {this.id,
      this.fullName,
      this.profilePicture,
      this.dateOfBirth,
      this.gender,
      this.address,
      this.phoneNumber,
      this.zoomId,
      this.role,
      this.loginMethod,
      this.socialToken,
      this.email,
      this.stripeCustomerId,
      this.stripeAccountId,
      this.isEmailVerified,
      this.isStripeVerified,
      this.isProfileComplete,
      this.hasUpdatedAthleteInfo,
      this.hasUpdatedBusinessInfo,
      this.fcmToken,
      this.createdAt,
      this.updatedAt,
      this.athleteInfo,
      this.businessInfo,
      this.userAthleticAchievements,
      this.userGallery,
      this.age,
      this.averageReceivedRating});

  AthleteModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    profilePicture = json['profilePicture'];
    dateOfBirth = json['dateOfBirth'];
    gender = json['gender'];
    address = json['address'];
    phoneNumber = json['phoneNumber'];
    zoomId = json['zoomId'];
    role = json['role'];
    loginMethod = json['loginMethod'];
    socialToken = json['socialToken'];
    email = json['email'];
    stripeCustomerId = json['stripeCustomerId'];
    stripeAccountId = json['stripeAccountId'];
    isEmailVerified = json['isEmailVerified'];
    isStripeVerified = json['isStripeVerified'];
    isProfileComplete = json['isProfileComplete'];
    hasUpdatedAthleteInfo = json['hasUpdatedAthleteInfo'];
    hasUpdatedBusinessInfo = json['hasUpdatedBusinessInfo'];
    fcmToken = json['fcmToken'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    athleteInfo = json['AthleteInfo'] != null
        ? new AthleteInfo.fromJson(json['AthleteInfo'])
        : null;
    businessInfo = json['BusinessInfo'];
    if (json['UserAthleticAchievements'] != null) {
      userAthleticAchievements = <UserAthleticAchievements>[];
      json['UserAthleticAchievements'].forEach((v) {
        userAthleticAchievements!.add(new UserAthleticAchievements.fromJson(v));
      });
    }
    if (json['UserGallery'] != null) {
      userGallery = <UserGallery>[];
      json['UserGallery'].forEach((v) {
        userGallery!.add(new UserGallery.fromJson(v));
      });
    }
    age = json['age'];
    averageReceivedRating = json['averageReceivedRating'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['profilePicture'] = this.profilePicture;
    data['dateOfBirth'] = this.dateOfBirth;
    data['gender'] = this.gender;
    data['address'] = this.address;
    data['phoneNumber'] = this.phoneNumber;
    data['zoomId'] = this.zoomId;
    data['role'] = this.role;
    data['loginMethod'] = this.loginMethod;
    data['socialToken'] = this.socialToken;
    data['email'] = this.email;
    data['stripeCustomerId'] = this.stripeCustomerId;
    data['stripeAccountId'] = this.stripeAccountId;
    data['isEmailVerified'] = this.isEmailVerified;
    data['isStripeVerified'] = this.isStripeVerified;
    data['isProfileComplete'] = this.isProfileComplete;
    data['hasUpdatedAthleteInfo'] = this.hasUpdatedAthleteInfo;
    data['hasUpdatedBusinessInfo'] = this.hasUpdatedBusinessInfo;
    data['fcmToken'] = this.fcmToken;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.athleteInfo != null) {
      data['AthleteInfo'] = this.athleteInfo!.toJson();
    }
    data['BusinessInfo'] = this.businessInfo;
    if (this.userAthleticAchievements != null) {
      data['UserAthleticAchievements'] =
          this.userAthleticAchievements!.map((v) => v.toJson()).toList();
    }
    if (this.userGallery != null) {
      data['UserGallery'] = this.userGallery!.map((v) => v.toJson()).toList();
    }
    data['age'] = this.age;
    data['averageReceivedRating'] = this.averageReceivedRating;
    return data;
  }
}

class AthleteInfo {
  int? id;
  int? userId;
  String? instagramUsername;
  int? instagramFollowersCount;
  int? universityId;
  String? experience;
  String? schoolName;
  String? universityName;
  int? sportSubCategoryId;
  String? position;
  String? attachment;
  String? bio;
  String? createdAt;
  String? updatedAt;
  University? university;
  Sport? sport;

  AthleteInfo(
      {this.id,
      this.userId,
      this.instagramUsername,
      this.instagramFollowersCount,
      this.universityId,
      this.experience,
      this.schoolName,
      this.universityName,
      this.sportSubCategoryId,
      this.position,
      this.attachment,
      this.bio,
      this.createdAt,
      this.updatedAt,
      this.university,
      this.sport});

  AthleteInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    instagramUsername = json['instagramUsername'];
    instagramFollowersCount = json['instagramFollowersCount'];
    universityId = json['universityId'];
    experience = json['experience'];
    schoolName = json['schoolName'];
    universityName = json['universityName'];
    sportSubCategoryId = json['sportSubCategoryId'];
    position = json['position'];
    attachment = json['attachment'];
    bio = json['bio'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    university = json['University'] != null
        ? new University.fromJson(json['University'])
        : null;
    sport = json['Sport'] != null
        ? new Sport.fromJson(json['Sport'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['instagramUsername'] = this.instagramUsername;
    data['instagramFollowersCount'] = this.instagramFollowersCount;
    data['universityId'] = this.universityId;
    data['experience'] = this.experience;
    data['schoolName'] = this.schoolName;
    data['universityName'] = this.universityName;
    data['sportSubCategoryId'] = this.sportSubCategoryId;
    data['position'] = this.position;
    data['attachment'] = this.attachment;
    data['bio'] = this.bio;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.university != null) {
      data['University'] = this.university!.toJson();
    }
    if (this.sport != null) {
      data['SportSubCategory'] = this.sport!.toJson();
    }
    return data;
  }
}

class University {
  int? id;
  String? name;
  String? createdAt;

  University({this.id, this.name, this.createdAt});

  University.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['createdAt'] = this.createdAt;
    return data;
  }
}

// class SportSubCategory {
//   int? id;
//   int? sportId;
//   String? name;
//   String? createdAt;
//   String? updatedAt;
//   Sport? sport;

//   SportSubCategory(
//       {this.id,
//       this.sportId,
//       this.name,
//       this.createdAt,
//       this.updatedAt,
//       this.sport});

//   SportSubCategory.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     sportId = json['sportId'];
//     name = json['name'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     sport = json['Sport'] != null ? new Sport.fromJson(json['Sport']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['sportId'] = this.sportId;
//     data['name'] = this.name;
//     data['createdAt'] = this.createdAt;
//     data['updatedAt'] = this.updatedAt;
//     if (this.sport != null) {
//       data['Sport'] = this.sport!.toJson();
//     }
//     return data;
//   }
// }

class Sport {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  Sport({this.id, this.name, this.createdAt, this.updatedAt});

  Sport.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class UserAthleticAchievements {
  int? id;
  int? userId;
  String? gameName;
  int? medalCount;
  String? createdAt;
  String? updatedAt;

  UserAthleticAchievements(
      {this.id,
      this.userId,
      this.gameName,
      this.medalCount,
      this.createdAt,
      this.updatedAt});

  UserAthleticAchievements.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    gameName = json['gameName'];
    medalCount = json['medalCount'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['gameName'] = this.gameName;
    data['medalCount'] = this.medalCount;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class UserGallery {
  int? id;
  int? userId;
  String? path;
  String? createdAt;
  String? updatedAt;

  UserGallery(
      {this.id, this.userId, this.path, this.createdAt, this.updatedAt});

  UserGallery.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    path = json['path'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['path'] = this.path;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
