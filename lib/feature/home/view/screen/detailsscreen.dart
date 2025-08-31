import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../model/productModel.dart';

class Detailsscreen extends StatelessWidget {
  const Detailsscreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 30, left: 10, right: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  gradient: LinearGradient(
                    colors: [Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Image.network(
                        product.images.isNotEmpty ? product.images[0] : '',
                      ),
                    ),
                    Positioned(
                      top: 200,
                      left: 15,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.arrow_back_ios,
                          size: 35,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 200,
                      right: 15,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.notifications_none_outlined,
                          size: 35,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Text(
                product.title,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 10),
              Row(
                children: List.generate(5, (index) {
                  if (index < product.rating.floor()) {
                    return const Icon(
                      Icons.star,
                      color: Color(0xFFD4AF37),
                      size: 35,
                    );
                  } else if (index == product.rating.floor() &&
                      product.rating % 1 >= 0.5) {
                    return const Icon(
                      Icons.star_half,
                      color: Color(0xFFD4AF37),
                      size: 35,
                    );
                  } else {
                    return const Icon(
                      Icons.star_border,
                      color: Color(0xFFD4AF37),
                      size: 35,
                    );
                  }
                }),
              ),

              SizedBox(height: 25),
              Text(
                product.description,
                style: TextStyle(
                  fontSize: 23,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 50),
              Row(
                children: [
                  SizedBox(width: 5),
                  Text(
                    "\$${product.price.toString()}",
                    style: TextStyle(
                      fontSize: 25,
                      color: Color(0xFF9B7A1A),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 30),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF9B7A1A),
                        padding: EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "Order Now",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
