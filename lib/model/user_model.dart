// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'package:equatable/equatable.dart';
import 'package:highlight/resources/basic_export.dart';

class UserModel extends Equatable {
  final int id;
  final String firstName;
  final String lastName;
  final String profilePicture;
  final String dateOfBirth;
  final String bio;
  final String vehicleDetails;
  final String gender;
  final String role;
  final String loginMethod;
  final String email;
  final String phoneNumber;
  final String fcmToken;
  final UserAddress address;
  final String createdAt;
  final String updatedAt;

  const UserModel({
    required this.id,
    this.firstName = '',
    this.lastName = '',
    this.profilePicture = '',
    this.dateOfBirth = '',
    this.bio = '',
    this.vehicleDetails = '',
    this.gender = '',
    this.role = '',
    this.loginMethod = '',
    this.email = '',
    this.phoneNumber = '',
    this.fcmToken = '',
    this.createdAt = '',
    this.updatedAt = '',
    this.address = const UserAddress(),
  });

  String get fullName => '$firstName $lastName';
  String get age => dateOfBirth.getAgeFromDob();

  @override
  List<Object?> get props => [
        id,
        firstName,
        lastName,
        profilePicture,
        dateOfBirth,
        bio,
        vehicleDetails,
        gender,
        role,
        loginMethod,
        email,
        phoneNumber,
        fcmToken,
        createdAt,
        updatedAt,
        address,
      ];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'profilePicture': profilePicture,
      'dateOfBirth': dateOfBirth,
      'bio': bio,
      'vehicleDetails': vehicleDetails,
      'gender': gender,
      'role': role,
      'loginMethod': loginMethod,
      'email': email,
      'phoneNumber': phoneNumber,
      'fcmToken': fcmToken,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'UserAddress': address,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as int,
      firstName: map['firstName'] as String? ?? '',
      lastName: map['lastName'] as String? ?? '',
      profilePicture: map['profilePicture'] as String? ?? '',
      dateOfBirth: map['dateOfBirth'] as String? ?? '',
      bio: map['bio'] as String? ?? '',
      vehicleDetails: map['vehicleDetails'] as String? ?? '',
      gender: map['gender'] as String? ?? '',
      role: map['role'] as String? ?? '',
      loginMethod: map['loginMethod'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phoneNumber: map['phoneNumber'] as String? ?? '',
      fcmToken: map['fcmToken'] as String? ?? '',
      createdAt: map['createdAt'] as String? ?? '',
      updatedAt: map['updatedAt'] as String? ?? '',
      address: UserAddress.fromMap(
          map['UserAddress'] as Map<String, dynamic>? ?? {}),
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

class UserAddress extends Equatable {
  final String? country;
  final String state;
  final String city;
  final String streetAddress;
  final String createdAt;
  final String updatedAt;

  const UserAddress({
    this.country,
    this.state = '',
    this.city = '',
    this.streetAddress = '',
    this.createdAt = '',
    this.updatedAt = '',
  });

  @override
  List<Object?> get props => [
        country,
        state,
        city,
        streetAddress,
        createdAt,
        updatedAt,
      ];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'country': country,
      'state': state,
      'city': city,
      'streetAddress': streetAddress,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  factory UserAddress.fromMap(Map<String, dynamic> map) {
    return UserAddress(
      country: map['country'] as String? ?? '',
      state: map['state'] as String? ?? '',
      city: map['city'] as String? ?? '',
      streetAddress: map['streetAddress'] as String? ?? '',
      createdAt: map['createdAt'] as String? ?? '',
      updatedAt: map['updatedAt'] as String? ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory UserAddress.fromJson(String source) =>
      UserAddress.fromMap(json.decode(source) as Map<String, dynamic>);
}

class UserAuth extends LocalStorage {
  static String token = '';

  final Map<String, dynamic> map;
  UserAuth({this.map = const {}}) : super(fileName: "user_auth", value: map);

  @override
  Future<void> clear() async {
    await clearLocal();
    token = '';
  }

  String get accessToken => map['token'] as String? ?? '';

  @override
  Future<void> init() async {
    token = UserAuth(map: await readFromFile()).accessToken;
  }
}
