import 'package:hive/hive.dart';
part 'card_model.g.dart';

@HiveType(typeId: 1)
class CardModel extends HiveObject {
  @HiveField(0)
  String cardHolder;

  @HiveField(1)
  String cardNumber;

  @HiveField(2)
  String expiryDate;

  @HiveField(3)
  String cardImage; // لو عايز تحفظ الصورة من الكاميرا مثلاً

  CardModel({
    required this.cardHolder,
    required this.cardNumber,
    required this.expiryDate,
    required this.cardImage,
  });
}