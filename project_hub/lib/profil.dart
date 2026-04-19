import 'package:flutter/material.dart';

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        leading: IconButton(
          icon: const Icon(Icons.dashboard, color: Colors.white),
          tooltip: 'Dashboard',
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Menuju Dashboard...')),
            );
          },
        ),
        title: const Text(
          'Halaman Profil',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            tooltip: 'Notifikasi',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tidak ada notifikasi baru')),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              if (value == 'Keluar') {
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Menu: $value dipilih')),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'Pengaturan', child: Text('Pengaturan')),
              const PopupMenuItem(value: 'Bantuan', child: Text('Bantuan')),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'Keluar',
                child: Text(
                  'Keluar ke Welcome',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: const AssetImage('lib/pprabil.jpg'),
              backgroundColor: Colors.grey.shade300,
            ),
            const SizedBox(height: 16),
            const Text(
              'Nama : Ahmad Rabil Herian',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Saya seorang asisten junior programer',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.email, color: Colors.blue),
                SizedBox(width: 10),
                Text('rabilsampit1636@gmail.com'),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.phone_android_rounded, color: Colors.blueAccent),
                SizedBox(width: 10),
                Text('0878XXXXXXXXX'),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.house, color: Colors.blueAccent),
                SizedBox(width: 10),
                Text('Sampit'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}