import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:latihan_responsi/models/amibo.dart';
import '../../models/favorite.dart';
import '../../services/hive_service.dart';
import '../../theme/app_theme.dart';

class DetailPage extends StatefulWidget {
  final Amiibo amiibo;
  const DetailPage({required this.amiibo});

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final favBox = Hive.box<FavoriteModel>('favorites');
    final isFav = favBox.values.any((f) => f.head == widget.amiibo.head);

    return Scaffold(
      backgroundColor: const Color(0xffF4F6F9),

      appBar: AppBar(
        backgroundColor: AppTheme.primaryBlue,
        elevation: 0,
        title: Text(
          widget.amiibo.name,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.yellow : Colors.white,
              size: 28,
            ),
            onPressed: () async {
              if (isFav) {
                final index = favBox.values
                    .toList()
                    .indexWhere((f) => f.head == widget.amiibo.head);
                if (index != -1) await HiveService.deleteFavoriteAt(index);
              } else {
                await HiveService.addFavorite(
                  FavoriteModel(
                    name: widget.amiibo.name,
                    gameSeries: widget.amiibo.gameSeries,
                    image: widget.amiibo.image,
                    head: widget.amiibo.head,
                  ),
                );
              }
              setState(() {});
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ==========================
            // IMAGE CENTERED
            // ==========================
            Center(
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    widget.amiibo.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),

            // ==========================
            // DETAIL CARD
            // ==========================
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              elevation: 6,
              shadowColor: Colors.black.withOpacity(0.15),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Amiibo Details",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    _detailRow("Nama", widget.amiibo.name),
                    const SizedBox(height: 12),

                    _detailRow("Game Series", widget.amiibo.gameSeries),
                    const SizedBox(height: 12),

                    _detailRow("Head Code", widget.amiibo.head),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ==========================
  // SMALL DETAIL ROW WIDGET
  // ==========================
  Widget _detailRow(String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
