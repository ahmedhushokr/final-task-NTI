//import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart';
//import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tag_app/data/models/product_model.dart';
import 'package:tag_app/presentation/pages/product_screen.dart';

class Cart_Product extends StatelessWidget {
  final ProductModel product;

  const Cart_Product({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    //final Color randomColor = product.images.isNotEmpty ? product.images[0] : "",
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductScreen(product: product)),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Container(
          //height: 120,
          decoration: BoxDecoration(),
          child: Row(
            children: [
              SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      maxLines: 1,

                      style: TextStyle(
                        color: Colors.black,

                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 10),

                    Text(
                      product.description,
                      maxLines: 2,
                      style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      " \$${product.price}",
                      maxLines: 1,

                      style: TextStyle(
                        color: Colors.black,

                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Container(
                width: 160,
                height: 180,
                decoration: BoxDecoration(
                  color: Color(0xFFF56c77),
                  // Colors.primaries[product.title.hashCode %
                  //     Colors.primaries.length],
                  // Color(0xffff8282),
                  // Colors.primaries[math.Random().nextInt(
                  //   Colors.primaries.length,

                  // Color(0xfff89ca5)
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Image.network(product.images),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
