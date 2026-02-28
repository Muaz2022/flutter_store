import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/entities/product.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductRepository _repository;

  ProductsCubit(this._repository) : super(ProductsInitial());

  Future<void> loadProducts() async {
    emit(ProductsLoading());
    try {
      final products = await _repository.getProducts();
      emit(ProductsLoaded(
        products: products,
        filteredProducts: products,
      ));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  void filterByCategory(String category) {
    final state = this.state;
    if (state is! ProductsLoaded) return;

    final filtered = category == 'الكل'
        ? state.products
        : state.products
            .where((p) => p.categoryAr == category)
            .toList();

    emit(state.copyWith(
      filteredProducts: _applySearch(filtered, state.searchQuery),
      selectedCategory: category,
    ));
  }

  void search(String query) {
    final state = this.state;
    if (state is! ProductsLoaded) return;

    final byCat = state.selectedCategory == 'الكل'
        ? state.products
        : state.products
            .where((p) => p.categoryAr == state.selectedCategory)
            .toList();

    emit(state.copyWith(
      filteredProducts: _applySearch(byCat, query),
      searchQuery: query,
    ));
  }

  List<Product> _applySearch(List<Product> products, String query) {
    if (query.isEmpty) return products;
    final q = query.toLowerCase();
    return products
        .where((p) =>
            p.title.toLowerCase().contains(q) ||
            p.categoryAr.contains(q) ||
            p.description.toLowerCase().contains(q))
        .toList();
  }

  List<String> get categories {
    final state = this.state;
    if (state is! ProductsLoaded) return [];
    final cats = state.products.map((p) => p.categoryAr).toSet().toList();
    return ['الكل', ...cats];
  }
}
