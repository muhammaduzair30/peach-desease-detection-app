import 'dart:convert';
import 'dart:typed_data';

class DetectionInfo {
  final String className;
  final double confidence;
  final List<int> bbox;  // [x1, y1, x2, y2]

  DetectionInfo({
    required this.className,
    required this.confidence,
    required this.bbox,
  });

  factory DetectionInfo.fromJson(Map<String, dynamic> json) {
    return DetectionInfo(
      className: json['class_name'],
      confidence: json['confidence'].toDouble(),
      bbox: List<int>.from(json['bbox']),  // Convert bbox to List<int>
    );
  }
}

class DetectionResponse {
  final String imageBase64;  // Store base64 string temporarily
  final List<DetectionInfo> detections;

  DetectionResponse({
    required this.imageBase64,
    required this.detections,
  });

  factory DetectionResponse.fromJson(Map<String, dynamic> json) {
    return DetectionResponse(
      imageBase64: json['image_base64'],
      detections: (json['detections'] as List)
          .map((item) => DetectionInfo.fromJson(item))
          .toList(),
    );
  }

  // Helper method to convert base64 to Image/File (for Flutter)
  Future<Uint8List> getAnnotatedImageBytes() async {
    return base64Decode(imageBase64);
  }
}