import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/product_model.dart';
import '../services/barcode_service.dart';
import '../services/product_api_service.dart';



class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController barcodeController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  String unit = 'gramos';

  void saveProduct() async {
    if (_formKey.currentState!.validate()) {
      final product = Product(
        barcode: barcodeController.text,
        name: nameController.text,
        unit: unit,
        price: double.parse(priceController.text),
      );

      await DatabaseHelper.instance.insertProduct(product);

      Navigator.pop(context);
    }
  }

  void scanBarcode() async {
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BarcodeService(
        onDetect: (code) async {
          barcodeController.text = code;

          final productData =
              await ProductApiService.getProductByBarcode(code);

          if (productData != null) {
            setState(() {
              nameController.text = productData['name']!;
            });
          }
        },
      ),
    ),
  );
}

  @override
  void dispose() {
    barcodeController.dispose();
    nameController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Producto')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              /// Código de barras
              TextFormField(
                controller: barcodeController,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Código de barras',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.qr_code_scanner),
                    onPressed: scanBarcode,
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Escanea el código' : null,
              ),

              const SizedBox(height: 15),

              /// Nombre
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del producto',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Ingresa el nombre' : null,
              ),

              const SizedBox(height: 15),

              /// Unidad
              DropdownButtonFormField<String>(
                initialValue: unit,
                items: const [
                  DropdownMenuItem(value: 'gramos', child: Text('Gramos')),
                  DropdownMenuItem(value: 'ml', child: Text('Mililitros')),
                  DropdownMenuItem(value: 'unidades', child: Text('Unidades')),
                ],
                onChanged: (value) {
                  setState(() {
                    unit = value!;
                  });
                },
                decoration: const InputDecoration(
                  labelText: 'Unidad',
                ),
              ),

              const SizedBox(height: 15),

              /// Precio
              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Precio',
                  prefixText: '\$ ',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Ingresa el precio' : null,
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: saveProduct,
                child: const Text('Guardar Producto'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
