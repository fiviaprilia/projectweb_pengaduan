
import 'package:flutter/material.dart';
import 'package:pengaduan_flutter/services/api_service.dart';

class PengaduanListPage extends StatefulWidget {
  final int userId;
  const PengaduanListPage({super.key, required this.userId});

  @override
  State<PengaduanListPage> createState() => _PengaduanListPageState();
}

class _PengaduanListPageState extends State<PengaduanListPage> {
  late Future<List<dynamic>> _futureList;

  @override
  void initState() {
    super.initState();
    _futureList = ApiService.getPengaduan(widget.userId);
  }

  String _truncate(String? s, [int len = 80]) {
    if (s == null) return '';
    return s.length <= len ? s : '${s.substring(0, len)}...';
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'selesai':
        return Colors.green;
      case 'diproses':
        return Colors.orange;
      default:
        return Colors.red; // menunggu
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Pengaduan'), backgroundColor: primary),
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
              return Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                elevation: 1,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  title: Text(item['judul'] ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(_truncate(item['isi_laporan'] ?? ''), style: TextStyle(color: Colors.grey[700])),
                      const SizedBox(height: 8),
                      Text('Tanggal: $tanggal', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                  trailing: Chip(
                    backgroundColor: _statusColor(status).withOpacity(0.12),
                    label: Text(status, style: TextStyle(color: _statusColor(status))),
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
