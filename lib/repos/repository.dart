import 'dart:convert';
import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart' as ref;
import 'package:path/path.dart';
import 'package:peachdetectionapp/model/responseModel.dart';
import 'package:peachdetectionapp/repos/ServerConstant.dart';
import 'package:peachdetectionapp/repos/failure.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'repository.g.dart';

@riverpod
HomeRepository homeRepository(HomeRepositoryRef ref) {  // Note: "HomeRepositoryRef" is auto-generated
  return HomeRepository();
}

class HomeRepository {
Future<Either<AppFailure, DetectionResponse>> detectDisease(File imageFile) async {
  try {
    print("I am repo function runninggg");
    final uri = Uri.parse("${ServerConstants.serverURL}/predict");
    final request = http.MultipartRequest('POST', uri);
    request.files.add(await http.MultipartFile.fromPath('file', imageFile.path));

    final streamedResponse = await request.send();
    final responseBody = await streamedResponse.stream.bytesToString();

    if (streamedResponse.statusCode != 200) {
      return Left(AppFailure('Failed: ${streamedResponse.statusCode}, $responseBody'));
    }

    // Parse JSON response
    final json = jsonDecode(responseBody) as Map<String, dynamic>;
    final detectionResponse = DetectionResponse.fromJson(json);
    print("Base64 from API: ${detectionResponse.imageBase64.length} characters");
    

    // For debugging - save the image to verify annotations
    final imageBytes = base64Decode(detectionResponse.imageBase64);
    final outputFile = File('${imageFile.parent.path}/annotated_${basename(imageFile.path)}');
    await outputFile.writeAsBytes(imageBytes);
    print("Saved annotated image to: ${outputFile.path}");
    

    return Right(detectionResponse);
  } catch (e) {
    return Left(AppFailure('Exception: ${e.toString()}'));
  }
}
}
