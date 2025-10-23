import 'package:hive/hive.dart';
part 'card_model.g.dart';

@HiveType(typeId: 1)
class CardModel extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String title;

  @HiveField(2)
  String email;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String website;

  CardModel({
    required this.name,
    required this.title,
    required this.email,
    required this.phone,
    required this.website
  });
}