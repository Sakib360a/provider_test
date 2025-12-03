import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/cart_list_screen.dart';
import 'package:provider_test/product_list_provider.dart';
import 'package:provider_test/product_model.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product list'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Consumer<ProductListProvider>(
              builder:
                  (
                    context,
                    productList,
                    _,
                  ) {
                    return Badge(
                      label: Text(
                        productList.cartProductCount.toString()
                      ),
                      child: IconButton(
                        onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>CartListScreen()));},
                        icon: Icon(Icons.shopping_cart, size: 30),
                      ),
                    );
                  },
            ),
          ),
        ],
      ),
      body: Consumer<ProductListProvider>(
        builder: (context, productListProvider, _) {
          return GridView.builder(
            itemCount: productListProvider.productList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemBuilder: (context, index) {
              final Product product = productListProvider.productList[index];
              final alreadyInCart = context.watch<ProductListProvider>().isAlreadyCarted(product.id);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Column(
                    children: [
                      Image.network(product.imageUrl, width: 60),
                      Text(product.name),
                      Text("\৳${product.price}"),
                      SizedBox(height: 10),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          minimumSize: Size(30, 35),
                          //maximumSize: Size(120, 60)
                        ),
                        onPressed: () {
                          if(alreadyInCart)
                            {
                              context.read<ProductListProvider>().removeFromCart(product.id);
                            }
                          else{
                            context.read<ProductListProvider>().addToCart(
                              product,
                            );
                          }

                        },
                        child: Text(
                          alreadyInCart ?
                          'Remove':'Add to cart',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
