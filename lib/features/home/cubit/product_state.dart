part of 'product_cubit.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<ProductModel> products;

  const ProductLoaded({required this.products});

  @override
  List<Object?> get props => [products];
}

class ProductByCategoryLoaded extends ProductState {
  final Map<String, List<ProductModel>> groupedProducts;

  const ProductByCategoryLoaded({required this.groupedProducts});

  @override
  List<Object?> get props => [groupedProducts];
}

class ProductError extends ProductState {
  final String message;

  const ProductError({required this.message});

  @override
  List<Object?> get props => [message];
}