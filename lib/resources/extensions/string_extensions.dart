import 'package:highlight/resources/app_enum.dart';
import 'package:timeago/timeago.dart' as timeago;


extension StringExtensions on String {
  String capatiliaze() => this[0].toUpperCase() + substring(1).toLowerCase();

  bool isValidEmail() {
    RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }

  bool isValidPassword() => length >= 8;

  String capitalizeEachWord() {
    String modifiedString = replaceAll('_', ' ');
    List<String> words = modifiedString.split(' ');
    for (int i = 0; i < words.length; i++) {
      words[i] =
          words[i][0].toUpperCase() + words[i].substring(1).toLowerCase();
    }
    return words.join(' ');
  }

  bool isValidPhoneNumber() {
    RegExp regex = RegExp(r'^\+(?:[0-9] ?){6,14}[0-9]$');
    return regex.hasMatch(this);
  }

  UserType toUserType() {
    switch (this) {
      case 'ATHLETE':
        return UserType.athlete;
      case 'BUSINESS':
        return UserType.business;
      default:
        return UserType.athlete;
    }
  }

  LoginType toLoginType() {
    switch (this) {
      case 'EMAIL':
        return LoginType.email;
      case 'GOOGLE':
        return LoginType.google;
      case 'FACEBOOK':
        return LoginType.facebook;
      case 'APPLE':
        return LoginType.apple;
      default:
        return LoginType.email;
    }
  }

  String getAgeFromDob() {
    DateTime birthDate = DateTime.parse(this);

    DateTime now = DateTime.now();

    int age = now.year - birthDate.year;

    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    if (age > 0) {
      return '$age years old';
    } else {
      return '';
    }
  }

  String formatTimestamp() {    
    final date = isEmpty ? DateTime.now() : DateTime.parse(this);   
    final now = DateTime.now();
    final difference = now.difference(date);

    return timeago.format(now.subtract(difference));
  }
}
