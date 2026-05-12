import 'package:flutter/material.dart';
import 'package:luminar_machine_test_mocktest/controller/productController.dart';
import 'package:luminar_machine_test_mocktest/view/productview.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(

      providers: [
        ChangeNotifierProvider(create: (context) => Productcontroller()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:  Productview(),
      ),
    );
  }
}
