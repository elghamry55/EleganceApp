import 'package:app1/feature/home/model/productModel.dart';
import 'package:app1/feature/home/view/screen/detailsscreen.dart';
import 'package:flutter/material.dart';

class ProductWidget extends StatelessWidget {
  final ProductModel productModel;

  const ProductWidget({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Detailsscreen(product: productModel),
          ),
        );
      },
      child: Card(
        elevation: 10,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Color(0xFF9B7A1A)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  productModel.title,
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF6F4E37),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 15,),
                Image.network(
                  productModel.images.isNotEmpty ? productModel.images[0] : '',
                ),
                SizedBox(height: 20,),

                Text(
                  "\$ ${productModel.price.toString()}",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6F4E37),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
