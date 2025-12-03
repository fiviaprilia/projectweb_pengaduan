import 'package:flutter/material.dart';
import 'package:pengaduan_flutter/services/api_service.dart';

class TambahPengaduanPage extends StatefulWidget {
  final int idUser;
  const TambahPengaduanPage({super.key, required this.idUser});

  @override
  State<TambahPengaduanPage> createState() => _TambahPengaduanPageState();
}

class _TambahPengaduanPageState extends State<TambahPengaduanPage> {
  final TextEditingController judulController = TextEditingController();
  final TextEditingController isiController = TextEditingController();
  bool _loading = false;

  Future<void> _kirimPengaduan() async {
    final judul = judulController.text.trim();
    final isi = isiController.text.trim();

    if (judul.isEmpty || isi.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Judul dan isi tidak boleh kosong')));
      return;
    }

    setState(() => _loading = true);
    try {
      final res = await ApiService.kirimPengaduan(widget.idUser, judul, isi);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Pengaduan terkirim')));
      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal: $e')));
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Pengaduan'), backgroundColor: primary),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: judulController,
              decoration: InputDecoration(
                labelText: 'Judul Pengaduan',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TextField(
                controller: isiController,
                maxLines: null,
                expands: true,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  labelText: 'Isi Laporan',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _kirimPengaduan,
                child: _loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Kirim Pengaduan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
