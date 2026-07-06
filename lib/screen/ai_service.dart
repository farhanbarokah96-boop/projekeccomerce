import 'dart:convert';
import 'package:http/http.dart' as http;

/// Service untuk komunikasi dengan AI open-source (Llama 3.3 70B via Groq).
///
/// PENTING: Flutter TIDAK memanggil Groq API secara langsung.
/// - Di Flutter Web, browser akan memblokir request itu karena CORS.
/// - Kalau API key ditaruh di Flutter (web maupun mobile), siapapun bisa
///   melihatnya lewat DevTools/decompile dan memakainya tanpa izin.
///
/// Solusinya: Flutter memanggil backend PHP kita sendiri (chat.php),
/// dan PHP itu yang meneruskan request ke Groq dengan API key tersimpan
/// aman di server. Sama persis pola seperti produkservice.dart yang
/// memanggil products.php.
class AIChatService {
  // URL Cloudflare Worker (proxy AI online, tidak bergantung WiFi lokal)
  static const String _baseUrl =
      'https://little-grass-db2a.farhan-barokah11.workers.dev';

  /// Kirim riwayat percakapan ke AI dan kembalikan balasannya.
  /// [history] berisi list map {'role': 'user'|'assistant', 'content': '...'}
  /// urut dari pesan paling lama ke paling baru.
  static Future<String> sendMessage(List<Map<String, String>> history) async {
    try {
      final response = await http
          .post(
            Uri.parse(_baseUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'messages': history}),
          )
          .timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['reply'] != null) {
        final reply = (data['reply'] as String).trim();
        return reply.isNotEmpty ? reply : '⚠️ AI tidak memberikan balasan.';
      }

      final errMsg = data['error'] ?? 'Terjadi kesalahan tidak diketahui';
      return '⚠️ Error: $errMsg';
    } catch (e) {
      return '⚠️ Gagal terhubung ke server AI. Periksa koneksi internet '
          'atau alamat server Anda.';
    }
  }
}