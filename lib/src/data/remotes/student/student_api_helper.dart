import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/student_model.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';

class StudentApiHelper {
  final Dio dio;
  StudentApiHelper(this.dio);

  Future<BaseResponse> importStudentsFile({
    required Uint8List fileBytes,
    required String fileName,
    required String mimeType,
  }) async {
    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(
        fileBytes,
        filename: fileName,
        contentType: DioMediaType.parse(mimeType),
      ),
    });

    final response = await dio.post(
      '${Environment.baseUrl}students/import',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );

    return BaseResponse.fromJson(
      response.data,
      (data) =>
          (data as List<dynamic>)
              .map((e) => StudentModel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }
}
