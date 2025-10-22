import 'package:bussiness_code/data/models/card_model.dart';
import 'package:equatable/equatable.dart';

abstract class CardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddCardRequested extends CardEvent {
  final CardModel card;

  AddCardRequested(this.card);

  @override
  List<Object?> get props => [card];
}

class LoadCardsRequested extends CardEvent {}

class DeleteCardRequested extends CardEvent {
  final CardModel card;

  DeleteCardRequested(this.card);

  @override
  List<Object?> get props => [card];
}