import 'package:ecomarce_app/data/helper/api_helper.dart';
import 'package:ecomarce_app/domen/constant/app_url.dart';

class ProductRepository {

  ApiHelper apiHelper;
  ProductRepository({required this.apiHelper});

  Future<dynamic> fetchProduct() async{
    try{
      dynamic mData =  await apiHelper.postApi(url: AppUrl.PRODUCT_URL);
      return mData;
    }catch (e){
      rethrow;
    }

  }
}