import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/user.dart';

class ProfilePage extends StatefulWidget {
  final UserModel user;
  const ProfilePage({required this.user});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? photo;
  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    if (widget.user.profileImage != null &&
        !widget.user.profileImage!.startsWith('assets/')) {
      photo = File(widget.user.profileImage!);
    }
  }

  Future<void> _change(ImageSource s) async {
    final p = await picker.pickImage(source: s, maxWidth: 800);
    if (p == null) return;
    setState(() => photo = File(p.path));
    widget.user.profileImage = p.path;
    widget.user.save();
  }

  void _showImagePicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              height: 4,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Ambil dari Kamera'),
              onTap: () {
                Navigator.pop(context);
                _change(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text('Pilih dari Galeri'),
              onTap: () {
                Navigator.pop(context);
                _change(ImageSource.gallery);
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _profileDetail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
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
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ============================== AVATAR ==============================
            GestureDetector(
              onTap: _showImagePicker,
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage: photo != null
                          ? FileImage(photo!)
                          : (widget.user.profileImage != null
                              ? AssetImage(widget.user.profileImage!)
                                  as ImageProvider
                              : const AssetImage('assets/avatar_default.png')),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Tap untuk mengganti foto",
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  )
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ========================== CARD DETAIL USER ==========================
            SizedBox(
              width: double.infinity,
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Informasi Pengguna",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),

                      _profileDetail("Nama", widget.user.name),
                      _profileDetail("NIM", widget.user.nim),
                      _profileDetail("Akun", widget.user.username),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ========================== CARD DETAIL AKADEMIK ==========================
            SizedBox(
              width: double.infinity,
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Informasi Akademik",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),
                      Text("Kelas: Praktikum PAM SI-D",
                          style: TextStyle(fontSize: 16)),
                      Text("Program Studi: Sistem Informasi",
                          style: TextStyle(fontSize: 16)),
                      Text("Jurusan: Informatika",
                          style: TextStyle(fontSize: 16)),
                      Text("Fakultas: Teknik Industri",
                          style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
