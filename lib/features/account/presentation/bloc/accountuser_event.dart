part of 'accountuser_bloc.dart';

@immutable
abstract class AccountuserEvent {}

class GetAccountInfoEvent extends AccountuserEvent {}

class ChangeEmailEvent extends AccountuserEvent {
  final String newEmail;
  ChangeEmailEvent({required this.newEmail});
}

class ChangeNameEvent extends AccountuserEvent {
  final String newName;
  ChangeNameEvent({required this.newName});
}

class ChangeNumberEvent extends AccountuserEvent {
  final String newNumber;
  ChangeNumberEvent({required this.newNumber});
}

class ChargeAmountEvent extends AccountuserEvent {
  final String receiverCardNumber;
  final String amount;

  ChargeAmountEvent({required this.receiverCardNumber, required this.amount});
}
