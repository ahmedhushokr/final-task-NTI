import 'package:flutter/material.dart';
import 'package:task_nti/widget/custem_widget_popularDoctor.dart';
import 'package:task_nti/widget/custom_widget_card.dart';
import 'package:task_nti/widget/mylist.dart';
//import 'package:task_nti/features/home/view/screen/screen2.dart';
//import 'package:task_nti/widget/myclass.dart';
//import 'features/home/view/screen/screen2.dart';
//import 'widget/button.dart';
//import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          //padding: EdgeInsets.all(10),
          child: Center(
            child: Icon(Icons.arrow_back_ios_new, color: Color(0XFF677294)),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 22),
            child: Icon(Icons.search, color: Color(0XFF677294), size: 33),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),

            SizedBox(
              height: 22,
              width: double.infinity,
              child: Row(
                children: [
                  Text(
                    'Popular Doctor',
                    style: TextStyle(
                      color: Color(0xff333333),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Spacer(),
                  Text(
                    'See all >',
                    style: TextStyle(
                      color: Color(0xff333333),
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 22),

            SizedBox(
              height: 215,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return PopularDoctor(model2: list[index]);
                },
              ),
            ),
            SizedBox(height: 20),

            Text(
              'Category',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 5),

            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return MyWidget(model: list[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
