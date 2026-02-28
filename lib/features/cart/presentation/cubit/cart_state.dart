part of 'cart_cubit.dart';

class CartItem extends Equatable {
  final Product product;
  final int quantity;

  const CartItem({required this.product, required this.quantity});

  double get subtotal => product.price * quantity;

  @override
  List<Object?> get props => [product.id, quantity];
}

class CartState extends Equatable {
  final Map<int, CartItem> items;

  const CartState({this.items = const {}});

  int get totalItems => items.values.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => items.values.fold(0, (sum, item) => sum + item.subtotal);
  List<CartItem> get itemsList => items.values.toList();
  bool get isEmpty => items.isEmpty;

  @override
  List<Object?> get props => [items];
}
