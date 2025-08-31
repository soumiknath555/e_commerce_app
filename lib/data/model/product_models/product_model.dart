class ProductDataModels {
  bool? status;
  String? message;
  List<ProductModel>? data;

  ProductDataModels({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProductDataModels.fromJson(Map<String, dynamic> json) {

    List<ProductModel> mProduct = [];

    for(Map<String , dynamic> eachProduct in json ["data"] ) {
      var eachData = ProductModel.fromJson(eachProduct);
      mProduct.add(eachData);

    }


    return ProductDataModels(
      status: json["status"],
      message: json["message"],
      data: mProduct,
    );
  }
}

class ProductModel {
  int? id;
  String? name;
  String? updated_at;
  String? price;
  String? image;
  String? category_id;
  String? status;
  String? created_at;

  ProductModel({
    required this.id,
    required this.name,
    required this.updated_at,
    required this.price,
    required this.image,
    required this.category_id,
    required this.status,
    required this.created_at,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      name: json["name"],
      updated_at: json["updated_at"],
      price: json["price"].toString() ,
      image: json["image"],
      category_id: json["category_id"],
      status: json["status"],
      created_at: json["created_at"],
    );
  }
}
