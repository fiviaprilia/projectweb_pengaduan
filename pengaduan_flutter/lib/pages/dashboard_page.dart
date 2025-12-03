import 'package:flutter/material.dart';
import 'tambah_pengaduan.dart';
import 'pengaduan_list.dart';


class DashboardPage extends StatelessWidget {
  final int userId;
  final String nama;
  final String role;

  const DashboardPage({
    super.key,
    required this.userId,
    required this.nama,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Pengaduan'),
        backgroundColor: primary,
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Selamat datang, $nama',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('Role: $role', style: TextStyle(color: Colors.grey[700])),
            const SizedBox(height: 24),

            // Menu cards (2 menu) arranged horizontally
            Row(
              children: [
                Expanded(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TambahPengaduanPage(idUser: userId),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add_circle_outline, size: 36, color: primary),
                            const SizedBox(height: 8),
                            const Text('Tambah Pengaduan', textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PengaduanListPage(userId: userId),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.list_alt, size: 36, color: primary),
                            const SizedBox(height: 8),
                            const Text('Lihat Pengaduan', textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
            const Text('Menu Lainnya', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            // contoh tambahan sederhana: profile / logout (non-functional UI)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(backgroundColor: primary, child: Icon(Icons.person, color: Colors.white)),
              title: Text(nama),
              subtitle: Text('Akun: $role'),
              trailing: TextButton.icon(
                onPressed: () {
                  Navigator.popUntil(context, ModalRoute.withName('/'));
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
