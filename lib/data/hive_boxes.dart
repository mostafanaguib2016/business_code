import 'package:hive/hive.dart';
import 'models/user_model.dart';
import 'models/card_model.dart';

class HiveBoxes {
  static Box<UserModel> usersBox() => Hive.box<UserModel>('users');
  static Box<CardModel> cardsBox() => Hive.box<CardModel>('cards');

  static Box<UserModel> getUsersBox() => Hive.box<UserModel>('users');
  static Box<CardModel> getCardsBox() => Hive.box<CardModel>('cards');
}