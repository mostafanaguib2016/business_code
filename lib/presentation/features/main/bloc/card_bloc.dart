import 'package:bussiness_code/data/hive_boxes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'card_event.dart';
import 'card_state.dart';

class CardBloc extends Bloc<CardEvent, CardState> {
  CardBloc() : super(const CardState()) {
    on<AddCardRequested>(_onAddCardRequested);
    on<LoadCardsRequested>(_onLoadCardsRequested);
    on<DeleteCardRequested>(_onDeleteCardRequested);
  }

  Future<void> _onAddCardRequested(
      AddCardRequested event, Emitter<CardState> emit) async {
    emit(state.copyWith(loading: true));

    final cardsBox = HiveBoxes.getCardsBox();

    // حفظ الكارت الجديد
    await cardsBox.add(event.card);

    // تحديث الليست بعد الإضافة
    final updatedCards = cardsBox.values.toList();
    emit(state.copyWith(cards: updatedCards, loading: false));
  }

  Future<void> _onLoadCardsRequested(
      LoadCardsRequested event, Emitter<CardState> emit) async {
    emit(state.copyWith(loading: true));
    final cardsBox = HiveBoxes.getCardsBox();
    final allCards = cardsBox.values.toList();
    emit(state.copyWith(cards: allCards, loading: false));
  }

  Future<void> _onDeleteCardRequested(
      DeleteCardRequested event, Emitter<CardState> emit) async {
    emit(state.copyWith(loading: true));

    final cardsBox = HiveBoxes.getCardsBox();
    await event.card.delete();

    final updatedCards = cardsBox.values.toList();
    emit(state.copyWith(cards: updatedCards, loading: false));
  }
}