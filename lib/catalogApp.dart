import 'package:flutter/material.dart';
import 'package:flutter_exam_2/productListPage.dart';

class CatalogApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductListPage(),
    );
  }

}