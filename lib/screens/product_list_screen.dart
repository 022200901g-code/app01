import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/product_model.dart';
import 'product_from_screen.dart';


class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> products = [];

  void loadProducts() async {
    products = await DatabaseHelper.instance.getProducts();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bodega')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductFormScreen()),
          );
          loadProducts();
        },
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (_, i) {
          return ListTile(
            title: Text(products[i].name),
            subtitle: Text('\$${products[i].price}'),
          );
        },
      ),
    );
  }
}
