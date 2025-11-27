class Amiibo {
  final String name;
  final String gameSeries;
  final String image;
  final String head;

  Amiibo({required this.name, required this.gameSeries, required this.image, required this.head});

  factory Amiibo.fromJson(Map<String, dynamic> json) => Amiibo(
        name: json['name'] ?? '',
        gameSeries: json['gameSeries'] ?? '',
        image: json['image'] ?? '',
        head: json['head'] ?? '',
      );

  Map<String, dynamic> toJson() => {'name': name, 'gameSeries': gameSeries, 'image': image, 'head': head};
}