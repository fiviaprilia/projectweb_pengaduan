import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://10.0.2.2/pengaduan_api';


  // 🔹 LOGIN
  static Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login.php'),
      body: {
        'username': username,
        'password': password,
      },
    );

    if (response.statusCode == 200) return json.decode(response.body);
    return {'success': false, 'message': 'Gagal menghubungi server'};
  }

  // 🔹 REGISTER
  static Future<Map<String, dynamic>> register(String nama, String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register.php'),
      body: {
        'nama': nama,
        'username': username,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      return {'success': false, 'message': 'Gagal mendaftar'};
    }
  }

  // 🔹 TAMBAH PENGADUAN
  static Future<Map<String, dynamic>> kirimPengaduan(int idUser, String judul, String isi) async {
    final response = await http.post(
      Uri.parse('$baseUrl/tambah_pengaduan.php'),
      body: {
        'id_user': idUser.toString(),
        'judul': judul,
        'isi_laporan': isi,
      },
    );

    if (response.statusCode == 200) return json.decode(response.body);
    throw Exception('Gagal mengirim pengaduan');
  }

  // 🔹 LIHAT PENGADUAN BERDASARKAN USER
  static Future<List<dynamic>> getPengaduan(int idUser) async {
    final uri = Uri.parse('$baseUrl/lihat_pengaduan.php?id_user=$idUser');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final body = response.body.trim();

      // Validasi JSON
      if (!body.startsWith('[') && !body.startsWith('{')) {
        throw Exception('Invalid JSON dari server: ${body.length > 200 ? body.substring(0, 200) : body}');
      }

      return json.decode(body) as List<dynamic>;
    } else {
      throw Exception('Gagal memuat pengaduan (status ${response.statusCode})');
    }
  }
  // 🔹 LOGIN ADMIN
static Future<Map<String, dynamic>> loginAdmin(String username, String password) async {
  final response = await http.post(
    Uri.parse('$baseUrl/login_admin.php'),
    body: {
      'username': username,
      'password': password,
    },
  );

  if (response.statusCode == 200) {
    return json.decode(response.body);
  } else {
    return {'success': false, 'message': 'Gagal menghubungi server'};
  }
}

  // Ambil semua pengaduan (untuk admin)
  static Future<List<dynamic>> getAllPengaduan() async {
    final uri = Uri.parse('$baseUrl/get_all_pengaduan.php');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final body = response.body.trim();
      if (!body.startsWith('[') && !body.startsWith('{')) {
        throw Exception('Invalid JSON dari server: ${body.length > 200 ? body.substring(0,200) : body}');
      }
      return json.decode(body) as List<dynamic>;
    } else {
      throw Exception('Gagal memuat pengaduan (status ${response.statusCode})');
    }
  }

  // Update status pengaduan
  static Future<Map<String, dynamic>> updatePengaduanStatus(int idPengaduan, String status) async {
    final response = await http.post(
      Uri.parse('$baseUrl/update_status.php'),
      body: {
        'id_pengaduan': idPengaduan.toString(),
        'status': status,
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body) as Map<String, dynamic>;
    } else {
      return {'success': false, 'message': 'Gagal menghubungi server'};
    }
  }
}

