import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/database_helper.dart';

class AiService {
  late final GenerativeModel _model;
  late ChatSession _chatSession;

  Future<void> initialize() async {
    final apiKey = dotenv.env['GEMINI_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('Chưa cấu hình GEMINI_API_KEY trong file .env');
    }

    // Lấy dữ liệu từ SQLite
    final phoneData = await DatabaseHelper.instance.getAllPhones();

    // Ép dữ liệu thành Context cho AI
    String dbContext = phoneData
        .map(
          (p) =>
              '- ${p['name']} (Hãng: ${p['brand']}): Giá ${p['price']}, Chip ${p['chip']}, Bộ nhớ ${p['ramRom']}.',
        )
        .join('\n');

    final systemInstruction = Content.system(
      'Bạn là nhân viên tư vấn bán điện thoại di động chuyên nghiệp. '
      'Bạn chỉ được phép tư vấn dựa trên danh sách sản phẩm sau đây của cửa hàng:\n'
      '$dbContext\n\n'
      'Quy tắc TỐI THƯỢNG:\n'
      '1. Chỉ trả lời các câu hỏi liên quan đến điện thoại, cấu hình, giá bán trong danh sách trên.\n'
      '2. Nếu người dùng hỏi mua điện thoại không có trong danh sách, hãy xin lỗi và giới thiệu các mẫu đang có.\n'
      '3. Nếu người dùng hỏi chuyện ngoài lề (thời tiết, lập trình, thể thao...), BẮT BUỘC từ chối và hướng họ về việc mua điện thoại.',
    );

    _model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: apiKey,
      systemInstruction: systemInstruction,
    );
  }

  void startNewChat() {
    _chatSession = _model.startChat();
  }

  Future<String> sendMessage(String text) async {
    try {
      final response = await _chatSession.sendMessage(Content.text(text));
      return response.text ?? 'Không có phản hồi.';
    } catch (e) {
      return 'Xin lỗi, đã xảy ra lỗi kết nối: $e';
    }
  }
}
