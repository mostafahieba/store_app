import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:store_app/features/home/data/models/product_model.dart';
import 'package:store_app/features/home/data/repo/product_repo.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepo productRepo;

  ProductCubit({required this.productRepo}) : super(ProductInitial());

  Future<void> fetchAllProducts() async {
    emit(ProductLoading());
    try {
      final products = await productRepo.getAllProducts();
      emit(ProductLoaded(products: products));
    } catch (e) {
      emit(ProductError(message: e.toString()));
    }
  }

  Future<void> fetchProductById(int id) async {
    emit(ProductLoading());
    try {
      final product = await productRepo.getProductById(id);
      emit(ProductLoaded(products: [product]));
    } catch (e) {
      emit(ProductError(message: e.toString()));
    }
  }

  Future<void> fetchProductsByCategory() async {
    emit(ProductLoading());
    try {
      final grouped = await productRepo.getProductsByCategory();
      emit(ProductByCategoryLoaded(groupedProducts: grouped));
    } catch (e) {
      emit(ProductError(message: e.toString()));
    }
  }
}
