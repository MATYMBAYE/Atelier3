class ProductsRepository {
  static final List<Map<String, dynamic>> products = [
    {'id': '1', 'name': 'Laptop', 'price': 500000},
    {'id': '2', 'name': 'Phone', 'price': 300000},
    {'id': '3', 'name': 'Headset', 'price': 50000},
  ];

  static Map<String, dynamic>? getById(String id) {
    return products.firstWhere((p) => p['id'] == id);
  }
}