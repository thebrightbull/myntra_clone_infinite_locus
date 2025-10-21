import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myntra_clone_infinite_locus/blocs/cart/cart_bloc.dart';
import 'package:myntra_clone_infinite_locus/models/product.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Navbar(),
            pinned: true,
            surfaceTintColor: Colors.white,
            forceElevated: true,
            shadowColor: Colors.black,
          ),
          SliverGrid.count(
            mainAxisSpacing: 30,
            crossAxisSpacing: 30,
            crossAxisCount: 5,
            children: [
              ProductTile(
                product: Product(
                  productId: '1',
                  imgUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnfj3hXRo0ySnoHSOLlOB_JvmOI5cp_X4_dA&s',
                  productName: 'Shirt 1',
                  categoryName: 'Mens Shirt',
                  price: 550,
                ),
              ),
              ProductTile(
                product: Product(
                  productId: '2',
                  imgUrl:
                      'https://priveeparis.in/cdn/shop/files/black-luxury-shirt-diamond-pattern-priveeparis_f28cd0b7-b064-4175-a52b-b06116dc1c05.jpg?v=1731565120',
                  productName: 'Shirt 2',
                  categoryName: 'Mens Shirt2',
                  price: 530,
                ),
              ),
              ProductTile(
                product: Product(
                  productId: '3',
                  imgUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqJquxxB_nRWL8rXxwCqtS2TOTR9GNSaEWoQ&s',
                  productName: 'Shirt 3',
                  categoryName: 'Mens Shirt',
                  price: 500,
                ),
              ),

              ProductTile(
                product: Product(
                  productId: '4',
                  imgUrl:
                      'https://thehouseofrare.com/cdn/shop/files/OTAGOBLACK__OTAGOBLACK__0.jpg?v=1743586832',
                  productName: 'Shirt 4',
                  categoryName: 'Mens Shirt',
                  price: 400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProductTile extends StatelessWidget {
  final Product product;

  const ProductTile({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                Center(
                  child: Image.network(
                    product.imgUrl,
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  color: Colors.grey.shade100,
                  width: 120,
                  child: Row(
                    spacing: 2,
                    children: [
                      Text('3.8'), //rating
                      Icon(Icons.star, color: Colors.green),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('|'),
                      ),
                      Text('20'), //rating count
                    ],
                  ),
                ),
              ],
            ),
          ),
          Text(
            product.productName,
            textAlign: TextAlign.left,
            style: GoogleFonts.abel(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(product.categoryName),
          Text('Rs. ${product.price}'),
          SizedBox(
            height: 20,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Item added to bag')));
                context.read<CartBloc>().add(CartItemAdded(product: product));
              },
              child: Text('Add to bag', style: TextStyle(fontSize: 15)),
            ),
          ),
        ],
      ),
    );
  }
}

class Navbar extends StatelessWidget {
  Navbar({super.key});

  final _navTextStyle1 = GoogleFonts.lato(
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        spacing: 10,
        children: [
          SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: Image.network(
              height: 30,
              width: 30,
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUrnmr3CB1oDs0WqiWPzNxENXCnRE-1yKVKw&s",
            ),
          ),
          Expanded(flex: 1, child: Text('MEN', style: _navTextStyle1)),
          Expanded(flex: 1, child: Text('WOMEN', style: _navTextStyle1)),
          Expanded(flex: 1, child: Text('KIDS', style: _navTextStyle1)),
          Expanded(flex: 1, child: Text('HOME', style: _navTextStyle1)),
          Expanded(flex: 1, child: Text('BEAUTY', style: _navTextStyle1)),
          Expanded(flex: 1, child: Text('GENZ', style: _navTextStyle1)),
          Expanded(flex: 1, child: Text('STUDIO', style: _navTextStyle1)),
          Expanded(
            flex: 6,
            child: Center(
              child: DropdownMenu(
                width: 400,
                dropdownMenuEntries: [],
                leadingIcon: Icon(Icons.search),
              ),
            ),
          ),

          Expanded(
            child: Column(
              children: [
                Icon(Icons.person),
                Text('Profile', style: _navTextStyle1),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: InkWell(
                onTap: () {
                  context.go('/cart');
                },
                child: BlocBuilder<CartBloc, CartState>(
                  builder: (context, state) {
                    int cartCount = state.cartItems.length;

                    return Badge(
                      label: Text('$cartCount'),
                      child: Column(
                        children: [
                          Icon(Icons.shopping_cart_rounded),
                          Text('Bag', style: _navTextStyle1),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          SizedBox(width: 10),
        ],
      ),
    );
  }
}
