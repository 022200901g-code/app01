class Product {
  final int? id;
  final String barcode;
  final String name;
  final String unit; // gramos, ml, unidades
  final double price;

  Product({
    this.id,
    required this.barcode,
    required this.name,
    required this.unit,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'barcode': barcode,
      'name': name,
      'unit': unit,
      'price': price,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      barcode: map['barcode'],
      name: map['name'],
      unit: map['unit'],
      price: map['price'],
    );
  }
}
