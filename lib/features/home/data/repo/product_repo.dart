import 'package:store_app/core/network/dio_helper.dart';
import 'package:store_app/core/network/end_point.dart';
import 'package:store_app/features/home/data/models/product_model.dart';

class ProductRepo {
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final data = await DioHelper.getData(url: EndPoint.products);

      final products = data['products'] as List;
      return products.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Error fetching all products: $e");
    }
  }

  Future<ProductModel> getProductById(int id) async {
    try {
      final data = await DioHelper.getData(url: "${EndPoint.products}/$id");
      return ProductModel.fromJson(data);
    } catch (e) {
      throw Exception("Error fetching product with id $id: $e");
    }
  }

  Future<Map<String, List<ProductModel>>> getProductsByCategory() async {
    try {
      final allProducts = await getAllProducts();

      final Map<String, List<ProductModel>> grouped = {};

      for (var product in allProducts) {
        if (grouped.containsKey(product.category)) {
          grouped[product.category]!.add(product);
        } else {
          grouped[product.category] = [product];
        }
      }

      return grouped;
    } catch (e) {
      throw Exception("Error grouping products by category: $e");
    }
  }
}
