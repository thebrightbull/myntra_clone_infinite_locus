import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:myntra_clone_infinite_locus/models/product.dart';
import 'package:myntra_clone_infinite_locus/models/cart_item.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState(cartItems: [])) {
    on<CartItemAdded>((event, emit) {
      bool productInCart = false;
      List<CartItem> newCartItems = state.cartItems;
      final currentProduct = event.product;

      for (var cartItem in newCartItems) {
        if (cartItem.product.productId == currentProduct.productId) {
          cartItem.quantity++;
          productInCart = true;
          emit(CartState(cartItems: newCartItems));
          break;
        }
      }
      if (!productInCart) {
        CartItem newCartItem = CartItem(product: currentProduct, quantity: 1);
        newCartItems.add(newCartItem);
        emit(CartState(cartItems: newCartItems));
      }
    });

    on<CartItemRemoved>((event, emit) {
      List<CartItem> newCartItems = state.cartItems;
      final currentProductId = event.productId;

      for (var cartItem in newCartItems) {
        if (cartItem.product.productId == currentProductId) {
          newCartItems.remove(cartItem);
          emit(CartState(cartItems: newCartItems));
          break;
        }
      }
    });

    on<CartItemQuantityDecrease>((event, emit) {
      List<CartItem> newCartItems = state.cartItems;
      final currentProductId = event.productId;

      for (var cartItem in newCartItems) {
        if (cartItem.product.productId == currentProductId &&
            cartItem.quantity > 1) {
          cartItem.quantity--;

          emit(CartState(cartItems: newCartItems));
          break;
        }
      }
    });
  }
}
