import 'package:app1/feature/home/model/productModel.dart';
import 'package:app1/feature/home/view/widgets/productwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../data/data.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              "Elegance",
              style: TextStyle(
                fontSize: 35,
                color: Color(0xFF6F4E37),
                fontWeight: FontWeight.w700,
              ),
            ),
             SizedBox(height: 10),
            Card(
              elevation: 20,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  gradient: LinearGradient(
                    colors: [Color(0xFF9B7A1A), Color(0xFF3E2723)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  image: DecorationImage(
                      image: AssetImage("assets/images/img.png"),
                    fit: BoxFit.cover,
                  )
                ),
              ),
            ),

            SizedBox(height: 15),
            Expanded(
              child: FutureBuilder<List<ProductModel>>(
                future: getData(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return SpinKitCircle(color: Color(0xFF9B7A1A), size: 60);
                  }
                  return GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.5,
                        ),
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      return ProductWidget(productModel: snapshot.data![index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
