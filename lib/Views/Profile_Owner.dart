import 'package:aplikasiku_dewe/Widgets/Navbar.dart';
import 'package:flutter/material.dart';

class ProfileOwner extends StatelessWidget {
  const ProfileOwner({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushNamed(context, '/homePage');
            },
          ),
        ],
        title: const Text('Profile Owner'),
        backgroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(
                'Assets/images/fotoku.jpg', // Ganti dengan path foto asli
              ),
              child: const Text(''), 
              
              // Kosongkan jika pakai image
            ),
            const SizedBox(height: 16),

            // Nama
            Text(
              'Rasyid Fitra Purwanto',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),

            // Role
            Text(
              'Owner & Founder Car Gallery',
              style: TextStyle(
                color: Colors.grey[700],
                fontStyle: FontStyle.italic,
              ),
            ),

            const SizedBox(height: 24),

            // Bio
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Saya Rasyid Fitra Purwanto, pencinta mobil klasik sejak kecil. Saya membangun Car Gallery untuk berbagi koleksi mobil impian dan membantu orang lain menemukan mobil idaman mereka.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[800]),
              ),
            ),

            const SizedBox(height: 32),

            // Kontak
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildContactItem(Icons.email, 'rasyid@car-gallery.id'),
                _buildContactItem(Icons.phone, '+62 812 3456 7890'),
              ],
            ),

            const SizedBox(height: 32),

            // Tombol Aksi
            ElevatedButton.icon(
              onPressed: () {
                // Logika hubungi owner
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Mengirim pesan ke owner...')),
                );
              },
              icon: const Icon(Icons.message),
              label: const Text('Hubungi Saya'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown[100],
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MyNavbar(2),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, color: Colors.brown),
        const SizedBox(height: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
