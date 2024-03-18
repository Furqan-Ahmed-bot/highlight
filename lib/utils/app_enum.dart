enum UserType { athlete, business }

enum Gender { male, female }
enum AuthAction { signIn, signUp }
enum OTPFor { forgot, signUp }

enum PaymentType { applePay, googlePay, payPal, cashApp, card }

enum PaymentFor {
  subscription,
  rescueCharge,
  subscriptionUpgrade,
  cart,
  booking,
}

enum CardType {
  visa,
  mastercard,
  other,
}

enum RescueChargeStatus {
  pending,
  accepted,
  inProgress,
  completed,
}

enum JobStatus {
  pending,
  accepted,
  rejected,
  started,
  arrived,
  completed,
}

enum BookingType {
  scheduleCharge,
  residence,
  commercial,
  constructionSite,
  campsite
}
