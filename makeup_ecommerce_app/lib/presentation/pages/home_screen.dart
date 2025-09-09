import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tag_app/cubit/glamora_cubit.dart';
import 'package:tag_app/cubit/glamora_state.dart';

import 'package:tag_app/presentation/widgets/cart.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: Color(0xffff8282),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Searsh Product Name',
                            hintStyle: TextStyle(color: Color(0xffff8282)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(255, 228, 228, 228),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.more_vert),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 40, bottom: 10),
                      child: Container(
                        width: 200,
                        decoration: BoxDecoration(
                          color: Color(0xfffddce3),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            bottomLeft: Radius.circular(30),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                BlocBuilder<GlamoraCubit, GlamoraState>(
                  builder: (context, state) {
                    if (state is GlamoraLoading) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is GlamoraSuccess) {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 20,
                            right: 20,
                            top: 42,
                            bottom: 12,
                          ),
                          child: ListView.builder(
                            itemCount: state.glamora.length,
                            itemBuilder: (context, index) {
                              return Cart_Product(
                                product: state.glamora[index],
                              );
                            },
                          ),
                        ),
                      );
                    } else if (state is GlamoraFailure) {
                      return Center(child: Text('فم خطأ اي ياي ياي ياي'));
                    } else {
                      return Center(child: Text('فم غلط اي ياي ياي ياي'));
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
