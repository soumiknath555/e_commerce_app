import 'package:ecomarce_app/data/helper/api_helper.dart';
import 'package:ecomarce_app/domen/constant/app_url.dart';

class UserRepo {
  ApiHelper apiHelper;

  UserRepo({required this.apiHelper});

  dynamic RegisterUser({
    required String email,
    required String phone,
    required String password,
    required String name,
  }) async {
    try {
      return await apiHelper.postApi(
        isAuth: true,
        url: AppUrl.REGISTATION_URL,
        bodyParams: {
          "name": name,
          "mobile_number": phone,
          "email": email,
          "password": password,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> LoginUser({
    required String email,
    required String password,
  }) async {
    try {
      return await apiHelper.postApi(
        isAuth: true,
        url: AppUrl.LOGIN_URL,
        bodyParams: {"email": email, "password": password},
      );
    } catch (e) {
      rethrow;
    }
  }
}
