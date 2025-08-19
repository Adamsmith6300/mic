import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class TipPage extends StatefulWidget {
  @override
  TipPageState createState() => TipPageState();
}

class TipPageState extends State<TipPage> {
  List<StoreProduct>? _products;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      List<StoreProduct> products =
          await Purchases.getProducts(['tip_small', 'tip_medium', 'tip_large']);
      products.sort((a, b) => a.price.compareTo(b.price));
      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      print('Error fetching products: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> purchaseProduct(StoreProduct product) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    try {
      var res = await Purchases.purchaseStoreProduct(product);
      debugPrint('Purchase result: $res');
      scaffoldMessenger.showSnackBar(
        SnackBar(content: Text('Thank you for your support!')),
      );
    } catch (e) {
      print('Purchase failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Thank you for your support!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Please consider sending me a tip to support the app! I built and maintain it in my spare time. The server fees are quite expensive. Supporting the app helps me, a fellow Canadian, and allows other Canadians to use it!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 40),
                  if (_products?.isNotEmpty ?? false) ...[
                    ..._products!
                        .map((product) => Column(
                              children: [
                                ElevatedButton(
                                  onPressed: () => purchaseProduct(product),
                                  child: Text(
                                      '${product.title} (${product.priceString})'),
                                ),
                                if (product != _products!.last)
                                  const SizedBox(height: 16),
                              ],
                            ))
                        .toList(),
                  ] else
                    Text('No products available at the moment'),
                ],
              ),
      ),
    );
  }
}
