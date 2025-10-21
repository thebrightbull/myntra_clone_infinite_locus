import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myntra_clone_infinite_locus/blocs/cart/cart_bloc.dart';
import 'package:myntra_clone_infinite_locus/models/cart_item.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  List<CartItemTile> _builCartItems(List<CartItem> cartItems) {
    return cartItems
        .map<CartItemTile>((e) => CartItemTile(cartItem: e))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        title: Row(
          children: [
            SizedBox(width: 10),
            Image.network(
              height: 30,
              width: 30,
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUrnmr3CB1oDs0WqiWPzNxENXCnRE-1yKVKw&s",
            ),
            Spacer(),
            Text('100% Secure', style: GoogleFonts.lato(fontSize: 15)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: BlocBuilder<CartBloc, CartState>(
                      builder: (context, state) {
                        if (state.cartItems.isEmpty) {
                          return Center(child: Text('No Items in bag'));
                        }
                        return Column(
                          spacing: 10,
                          children: _builCartItems(state.cartItems),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CartItemTile extends StatelessWidget {
  final CartItem cartItem;
  const CartItemTile({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          Image.network(cartItem.product.imgUrl, height: 200),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(cartItem.product.productName),
                      Spacer(),
                      IconButton(
                        onPressed: () {
                          context.read<CartBloc>().add(
                            CartItemRemoved(
                              productId: cartItem.product.productId,
                            ),
                          );
                        },
                        icon: Icon(Icons.close),
                      ),
                    ],
                  ), //Product Name
                  Text(cartItem.product.categoryName), // Category
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (cartItem.quantity > 1) {
                            context.read<CartBloc>().add(
                              CartItemQuantityDecrease(
                                productId: cartItem.product.productId,
                              ),
                            );
                          } else {
                            context.read<CartBloc>().add(
                              CartItemRemoved(
                                productId: cartItem.product.productId,
                              ),
                            );
                          }
                        },
                        icon: Icon(Icons.remove_circle),
                      ),
                      IconButton(
                        onPressed: () {
                          context.read<CartBloc>().add(
                            CartItemAdded(product: cartItem.product),
                          );
                        },
                        icon: Icon(Icons.add_circle),
                      ),
                    ],
                  ),

                  Text(
                    'Total Price: ${cartItem.product.price * cartItem.quantity}',
                  ),
                  Text('Quantity ${cartItem.quantity}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
