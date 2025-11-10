import 'package:flutter/material.dart';
import 'login_page.dart'; // pastikan file login_page.dart ada

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/profil.png'),
            ),
            const SizedBox(height: 16),
            const Text(
              "Rifqi Nur Abdillah",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text("23670125", style: TextStyle(fontSize: 16)),
            const Text("RifqiNur@mail.com", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Prodi: Teknik Informatika"),
                SizedBox(width: 20),
                Text("Semester: 5"),
              ],
            ),
            const SizedBox(height: 30),

            // 🔹 Tombol kembali
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Kembali ke Dashboard"),
            ),

            const SizedBox(height: 20),

            // 🔹 Tombol Logout
            ElevatedButton.icon(
              onPressed: () {
                // Arahkan ke halaman login dan hapus semua route sebelumnya
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 12,
                ),
              ),
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text(
                "Logout",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
