import 'package:hive/hive.dart';
part 'card_model.g.dart';

@HiveType(typeId: 1)
class CardModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String ownerUserId; // link to user

  @HiveField(2)
  String title;

  @HiveField(3)
  String subtitle;

  @HiveField(4)
  String imagePath; // local path for picked image (mock scanned)

  @HiveField(5)
  DateTime createdAt;

  CardModel({
    required this.id,
    required this.ownerUserId,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}