import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
class ImageUtils {
  /// Compress image before encoding
  static Future<File> compressImage(File file) async {
    final bytes = await file.readAsBytes();
    final image = img.decodeImage(bytes)!;

    final resized = img.copyResize(image, width: 300);

    final compressed = img.encodeJpg(resized, quality: 70);

    return file..writeAsBytesSync(compressed);
  }

  static Future<String> encodeToBase64(File file) async {
    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }

  static Uint8List decodeFromBase64(String base64String) {
    return base64Decode(base64String);
  }
}
