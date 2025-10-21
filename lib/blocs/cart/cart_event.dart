part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class CartItemAdded extends CartEvent {
  final Product product;
  const CartItemAdded({required this.product});

  @override
  List<Object> get props => [product];
}

class CartItemRemoved extends CartEvent {
  final String productId;
  const CartItemRemoved({required this.productId});

  @override
  List<Object> get props => [productId];
}

class CartItemQuantityDecrease extends CartEvent {
  final String productId;
  const CartItemQuantityDecrease({required this.productId});

  @override
  List<Object> get props => [productId];
}
