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

      backgroundColor: Colors.grey[200],

      appBar: AppBar(

        backgroundColor: Colors.blue,

        title: const Text(

          "Product Detail",

          style: TextStyle(
            color: Colors.white,
          ),
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.center,

            children: [

              const SizedBox(height: 20),

              // IMAGE
              Center(

                child: SizedBox(

                  width: 250,
                  height: 250,

                  child: ClipRRect(

                    borderRadius:
                    BorderRadius.circular(20),

                    child: Image.network(

                      product.image,

                      fit: BoxFit.cover,

                      errorBuilder:
                          (
                          context,
                          error,
                          stackTrace,
                          ) {

                        return const Icon(
                          Icons.image,
                          size: 100,
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // NAME
              Text(

                product.name,

                textAlign: TextAlign.center,

                style: const TextStyle(

                  fontSize: 28,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // PRICE
              Text(

                "\$${product.price}",

                style: const TextStyle(

                  color: Colors.red,

                  fontSize: 24,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // DISCOUNT
              Container(

                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),

                decoration: BoxDecoration(

                  color: Colors.red,

                  borderRadius:
                  BorderRadius.circular(10),
                ),

                child: Text(

                  "Discount ${product.discountPercent}%",

                  style: const TextStyle(

                    color: Colors.white,

                    fontSize: 18,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // STAR
              Row(

                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  const Icon(

                    Icons.star,

                    color: Colors.amber,

                    size: 30,
                  ),

                  const SizedBox(width: 5),

                  Text(

                    "${product.starNumber}",

                    style: const TextStyle(
                      fontSize: 22,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // DESCRIPTION
              const Text(

                "This is a modern smartphone with high performance, beautiful design and powerful camera.",

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),

      // MENU DƯỚI
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: 1,

        selectedItemColor: Colors.blue,

        items: const [

          BottomNavigationBarItem(

            icon: Icon(Icons.home),

            label: "Home",
          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.phone_android),

            label: "Product Detail",
          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.shopping_cart),

            label: "Cart",
          ),
        ],
      ),
    );
  }
}