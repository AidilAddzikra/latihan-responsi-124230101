import 'package:flutter/material.dart';
import 'package:latihan_responsi/models/amibo.dart';
//import '../models/amiibo.dart';

class AmiiboCard extends StatelessWidget {
  final Amiibo amiibo;
  final VoidCallback onTap;
  final Widget trailing;

  const AmiiboCard({required this.amiibo, required this.onTap, required this.trailing});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(amiibo.image, width: 56, height: 56, fit: BoxFit.cover)),
        title: Text(amiibo.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(amiibo.gameSeries),
        trailing: trailing,
      ),
    );
  }
}