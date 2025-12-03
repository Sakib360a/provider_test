import 'package:flutter/cupertino.dart';
import 'package:provider_test/product_model.dart';

class ProductListProvider extends ChangeNotifier {
  final List<Product> _productList = [
    Product(
      id: 1,
      name: "iPhone X",
      price: 25000,
      imageUrl:
          "https://www.pngarts.com/files/3/IPhone-X-Download-PNG-Image.png",
    ),
    Product(
      id: 2,
      name: "iPhone Xs",
      price: 25000,
      imageUrl: "https://cdn.bdstall.com/product-image/giant_254678.jpg",
    ),
    Product(
      id: 3,
      name: "iPhone Xs Max",
      price: 25000,
      imageUrl:
          "https://www.mobiledokan.com/media/apple-iphone-xs-max-space-grey-official-image.webp",
    ),
    Product(
      id: 4,
      name: "iPhone 17",
      price: 25000,
      imageUrl:
          "https://www.mobiledokan.com/media/apple-iphone-17-lavender-official-image.webp",
    ),
    Product(
      id: 5,
      name: "iPhone 17 Pro",
      price: 25000,
      imageUrl:
          "https://assets.gadgetandgear.com/upload/media/iphone-17-pro-deep-blue238.jpeg",
    ),
    Product(
      id: 6,
      name: "iPhone 17 Pro Max",
      price: 25000,
      imageUrl:
          "https://www.mobiledokan.com/media/apple-iphone-17-pro-max-cosmic-orange-official-image.webp",
    ),
    Product(
      id: 7,
      name: "iPhone 16 Pro",
      price: 25000,
      imageUrl:
          "https://assets.gadgetandgear.com/upload/media/iphone-16-pro-512gb-black-titanium.jpeg",
    ),
    Product(
      id: 8,
      name: "iPhone 17 Air",
      price: 25000,
      imageUrl:
          "https://www.mobiledokan.com/media/apple-iphone-17-air-sky-blue-official-image.webp",
    ),
    Product(
      id: 9,
      name: "iPhone 16 Pro Max",
      price: 25000,
      imageUrl:
          "https://smartteleworld.com.bd/wp-content/uploads/2025/01/61giwQtR1qL._AC_UF10001000_QL80_.jpg",
    ),
  ];
  final List<Product> _cartProductList = [];
  List<Product> get productList => _productList;
  List<Product> get cartProductList => _cartProductList;
  int get cartProductCount => _cartProductList.length;

  void addToCart(Product p) {
    for (Product product in _cartProductList) {
      if(product.id == p.id)
        {
          return;
        }

    }
    _cartProductList.add(p);
    notifyListeners();
  }

  void removeFromCart(int id) {
    _cartProductList.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  bool isAlreadyCarted(int id) {
    return _cartProductList.where((e) => e.id == id).isNotEmpty;
  }
}
