class AthleteBankModel {
  final String name;
  final String accountNumber;
  final String image;

  AthleteBankModel({
    required this.name,
    required this.accountNumber,
    this.image = '',
  });
}
