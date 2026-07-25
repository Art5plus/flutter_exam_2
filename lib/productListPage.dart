import 'package:flutter/material.dart';
import 'package:flutter_exam_2/DetailPage.dart';

class ProductListPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = List.generate(
    10,
    (i) => {
      'title': 'Товар ${i + 1}',
      'decs': 'Описание товара ${i + 1}',
      'icon': IconData(
        Icons.shopping_bag.codePoint + (i * 2),
        fontFamily: Icons.shopping_bag.fontFamily,
        fontPackage: Icons.shopping_bag.fontPackage,
      ),
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Каталог'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];
          return Card(
            child: ListTile(
              leading: Icon(
                item['icon'] as IconData,
                size: 32,
                color: Colors.green,
              ),
              title: Text(item['title'] as String),
              subtitle: Text(item['decs'] as String),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      title: item['title'] as String,
                      decs: item['decs'] as String,
                      icon: item['icon'] as IconData,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}