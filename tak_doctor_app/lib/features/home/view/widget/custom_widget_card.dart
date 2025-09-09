import 'package:flutter/material.dart';
import 'package:task_nti/widget/mylist.dart';

class MyWidget extends StatefulWidget {
  //final IconData iconLive;
  final Mylist model;
  const MyWidget({super.key, required this.model});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(13.0),
          child: Row(
            children: [
              Container(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(widget.model.image, fit: BoxFit.cover),
              ),
              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          widget.model.name,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                            color: Colors.black,
                          ),
                        ),
                        Spacer(),
                        IconButton(
                          icon: Icon(
                            Icons.favorite,
                            color: isPressed ? Colors.red : Colors.grey,
                          ),

                          onPressed: () {
                            setState(() {
                              isPressed = !isPressed;
                            });
                          },
                        ),

                        //محتاج احط هنا spacer ليه لما احطه بيبوظ ال row كلها
                        //Icon(Icons.favorite, color: Colors.red),
                      ],
                    ),
                    Text(
                      widget.model.disc,
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 14,
                        color: Color(0XFF677294),
                      ),
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        SizedBox(
                          child: Row(
                            children: [
                              ...List.generate(
                                5,
                                (index) =>
                                    Icon(Icons.star, color: Color(0xffF6D060)),
                              ),
                            ],
                          ),
                        ),

                        Spacer(),
                        Text(
                          widget.model.review,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          widget.model.views,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            color: Color(0XFF677294),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
