import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_store/features/home/domain/entities/product.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  void addToCart(Product product) {
    final items = Map<int, CartItem>.from(state.items);
    if (items.containsKey(product.id)) {
      items[product.id] = CartItem(
        product: product,
        quantity: items[product.id]!.quantity + 1,
      );
    } else {
      items[product.id] = CartItem(product: product, quantity: 1);
    }
    emit(CartState(items: items));
  }

  void removeFromCart(int productId) {
    final items = Map<int, CartItem>.from(state.items);
    items.remove(productId);
    emit(CartState(items: items));
  }

  void decrementQuantity(int productId) {
    final items = Map<int, CartItem>.from(state.items);
    if (!items.containsKey(productId)) return;
    if (items[productId]!.quantity <= 1) {
      items.remove(productId);
    } else {
      items[productId] = CartItem(
        product: items[productId]!.product,
        quantity: items[productId]!.quantity - 1,
      );
    }
    emit(CartState(items: items));
  }

  void clearCart() => emit(const CartState());

  bool isInCart(int productId) => state.items.containsKey(productId);
  int quantityOf(int productId) => state.items[productId]?.quantity ?? 0;
}
