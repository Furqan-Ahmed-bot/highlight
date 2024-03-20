import 'package:equatable/equatable.dart';

class AthleteBankModel extends Equatable {
  final String name;
  final String accountNumber;
  final String image;

  const AthleteBankModel({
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
