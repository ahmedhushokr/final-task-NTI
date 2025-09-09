// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class CategoryWidget extends StatelessWidget {
  String image;
  String text;

  CategoryWidget({super.key, required this.image, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Image.asset('name'),
          ),
        ),
        Text('category'),
      ],
    );
  }
}
