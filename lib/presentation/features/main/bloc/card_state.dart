import 'package:bussiness_code/data/models/card_model.dart';
import 'package:equatable/equatable.dart';

class CardState extends Equatable {
  final List<CardModel> cards;
  final bool loading;
  final String? error;

  const CardState({this.cards = const [], this.loading = false, this.error});

  CardState copyWith({
    List<CardModel>? cards,
    bool? loading,
    String? error,
  }) {
    return CardState(
      cards: cards ?? this.cards,
      loading: loading ?? this.loading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [cards, loading, error];
}