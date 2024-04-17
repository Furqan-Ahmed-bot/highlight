import 'package:equatable/equatable.dart';

class BankModel extends Equatable {
  final String name;
  final String accountNumber;
  final String image;

  const BankModel({
    required this.name,
    required this.accountNumber,
    this.image = '',
  });

  @override
  List<Object?> get props => [
        name,
        accountNumber,
        image,
      ];
}
