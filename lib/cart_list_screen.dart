import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/product_list_provider.dart';
import 'package:provider_test/product_model.dart';

class CartListScreen extends StatelessWidget {
  const CartListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart')),
      body: Consumer<ProductListProvider>(
        builder: (context, productListProvider, child) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.separated(

              itemCount: productListProvider.cartProductList.length,
              itemBuilder: (context, index) {
                final Product product = productListProvider.cartProductList[index];
                return ListTile(
                  leading: Image.network(
                    product.imageUrl,
                  ),
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.name),
                      Text(
                        product.price
                            .toString(),
                      ),
                    ],
                  ),
                  trailing: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Color(0xffb54747)
                    ),
                      onPressed: () {
                        context.read<ProductListProvider>().removeFromCart(product.id);
                      }, child: Text('Remove')),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return const Divider();
              },
            ),
          );
        },
      ),
    );
  }
}
