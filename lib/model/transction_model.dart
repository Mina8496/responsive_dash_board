class TransctionModel {
  final String title, subTitle, amount;
  final bool isWithdrawal;

  const TransctionModel({
    required this.title,
    required this.subTitle,
    required this.amount,
    required this.isWithdrawal,
  });
}
