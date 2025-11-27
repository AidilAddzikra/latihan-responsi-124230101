import 'package:hive/hive.dart';
part 'favorite.g.dart';

@HiveType(typeId: 2)
class FavoriteModel extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String gameSeries;

  @HiveField(2)
  String image;

  @HiveField(3)
  String head;

  FavoriteModel({required this.name, required this.gameSeries, required this.image, required this.head});
}