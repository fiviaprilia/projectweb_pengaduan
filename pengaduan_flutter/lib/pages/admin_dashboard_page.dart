import 'package:flutter/material.dart';
import 'package:pengaduan_flutter/services/api_service.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  late Future<List<dynamic>> _futureList;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _futureList = ApiService.getAllPengaduan(); // ambil semua pengaduan
  }

  Future<void> _changeStatus(int id, String newStatus) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: Text('Ubah status menjadi "$newStatus"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Ya')),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      final res = await ApiService.updatePengaduanStatus(id, newStatus);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Done')));
      _load();
      setState(() {});
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'selesai':
        return Colors.green;
      case 'diproses':
        return Colors.orange;
      case 'ditolak':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Admin'),
        backgroundColor: Colors.blue[900], // beda dengan masyarakat
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _futureList,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final list = snapshot.data ?? [];
          if (list.isEmpty) return const Center(child: Text('Belum ada pengaduan'));

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemCount: list.length,
            itemBuilder: (context, i) {
              final item = list[i];
              final status = (item['status'] ?? '').toString();
              final tanggal = (item['tanggal'] ?? '').toString();
              final id = int.tryParse(item['id_pengaduan'].toString()) ?? 0;
              final judul = item['judul'] ?? '';
              final isi = item['isi_laporan'] ?? '';
              final namaUser = item['nama_user'] ?? 'Anonim';

              return Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  title: Text(judul, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(isi, maxLines: 2, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text('Dari: $namaUser', style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
                      const SizedBox(height: 4),
                      Text('Tanggal: $tanggal', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                  trailing: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Chip(label: Text(status), backgroundColor: _statusColor(status).withOpacity(0.15)),
                      const SizedBox(height: 8),
                      PopupMenuButton<String>(
                        onSelected: (v) => _changeStatus(id, v),
                        itemBuilder: (_) => const [
                          PopupMenuItem(value: 'diproses', child: Text('Set: Diproses')),
                          PopupMenuItem(value: 'selesai', child: Text('Set: Selesai')),
                          PopupMenuItem(value: 'ditolak', child: Text('Set: Ditolak')),
                        ],
                        child: const Icon(Icons.more_vert),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
