import 'package:flutter/material.dart';
import 'package:task_nti/widget/mylist.dart';

class PopularDoctor extends StatelessWidget {
  final Mylist model2;
  const PopularDoctor({super.key, required this.model2});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15.0),
      child: Container(
        width: 135,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              blurRadius: 40,
              color: Color(0xff00000014),
              offset: Offset(0, 0),
              spreadRadius: 0,
            ),
          ],
        ),

        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 130,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(12),
                  bottom: Radius.circular(2),
                ),
              ),
              child: Image.asset(model2.image, fit: BoxFit.cover),
            ),
            SizedBox(height: 7),
            Center(
              child: Column(
                children: [
                  Text(
                    model2.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    model2.disc,
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 10,
                      color: Color(0XFF677294),
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ...List.generate(
                        5,
                        (index) => Icon(
                          Icons.star,
                          color: Color(0xffF6D060),
                          size: 17,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 17),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
