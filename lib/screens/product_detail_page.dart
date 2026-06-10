import 'package:flutter/material.dart';

import '../model/product.dart';

class ProductDetailPage extends StatelessWidget {

  final Product product;

  const ProductDetailPage({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.blue,

        title: Text(
          "Product Detail",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.center,

          children: [

            SizedBox(

              width: 250,
              height: 250,

              child: ClipRRect(

                borderRadius:
                BorderRadius.circular(20),

                child: Image.network(

                  product.image,

                  fit: BoxFit.cover,

                  errorBuilder:
                      (context, error, stackTrace) {

                    return Icon(
                      Icons.image,
                      size: 100,
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              product.name,

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "\$${product.price}",

              style: TextStyle(
                color: Colors.red,
                fontSize: 24,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Discount: ${product.discountPercent}%",

              style: TextStyle(
                fontSize: 20,
              ),
            ),

            SizedBox(height: 10),

            Row(

              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                Icon(
                  Icons.star,
                  color: Colors.amber,
                ),

                SizedBox(width: 5),

                Text(
                  "${product.starNumber}",

                  style: TextStyle(
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}