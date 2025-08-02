class UserAccount {
  final int id;
  final String? cardNumber; 
  final String? phoneNumber; 
  final String username;
  final String money;

  UserAccount({
    required this.id,
    this.cardNumber,
    this.phoneNumber,
    required this.username,
    required this.money,
  });
}
