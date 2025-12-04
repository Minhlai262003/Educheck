import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/profile/requests/change_password_request.dart';
import 'package:retrofit/retrofit.dart';
import 'package:educheck_web/src/data/models/user_model.dart';

part 'profile_remote.g.dart'; // Retrofit will generate this file

@RestApi()
abstract class ProfileRemote {
  factory ProfileRemote(Dio dio) => 
  _ProfileRemote(dio, baseUrl: Environment.baseUrl);

  @GET("me")
  Future<BaseResponse<UserModel>> getProfile();

  @POST("change-password")
  Future<BaseResponse<void>> changePassword(
    @Body() ChangePasswordRequest request,
  );
}