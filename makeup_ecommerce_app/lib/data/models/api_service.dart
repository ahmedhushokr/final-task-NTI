import 'package:dio/dio.dart';
import 'package:tag_app/data/models/product_model.dart';

class GlamoraService {
  final Dio dio = Dio();
  Future<List<ProductModel>> getData() async {
    var res = await dio.get("https://dummyjson.com/products?limit=10");
    List data = res.data['products'];
    List<ProductModel> listModel = data
        .map((e) => ProductModel.fromJson(e))
        .toList();
    return listModel;
  }
}

// final Dio dio =Dio();
// Future<List<ProductModel>> getData() async{
//   var res = await dio.get("https://dummyjson.com/products?limit=10");
//   List data = res.data('products');
//   List<ProductModel> listModel = data.map((e) =>ProductModel.fromJson(e)).toList();
//   return listModel;
// }
