import 'package:flutter/material.dart';

import '../dao/product_dao.dart';
import '../model/product.dart';
import 'product_detail_page.dart';

class HomePage extends StatelessWidget {

  HomePage({super.key});

  final List<Product> products =
  ProductDAO.getAllProduct();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey[200],

      appBar: AppBar(

        backgroundColor: Colors.blue,

        title: const Text(

          "Products",

          style: TextStyle(
            color: Colors.white,
          ),
        ),

        centerTitle: true,
      ),

      body: Column(

        children: [

          // SEARCH
          Padding(

            padding: const EdgeInsets.all(10),

            child: TextField(

              decoration: InputDecoration(

                hintText: "Search",

                prefixIcon:
                const Icon(Icons.search),

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          // PRODUCT LIST
          Expanded(

            child: OrientationBuilder(

              builder: (context, orientation) {

                return GridView.builder(

                  padding:
                  const EdgeInsets.all(10),

                  itemCount: products.length,

                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(

                    // Dọc = 1 cột
                    // Ngang = 2 cột
                    crossAxisCount:
                    orientation ==
                        Orientation.portrait
                        ? 1
                        : 2,

                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,

                    childAspectRatio:
                    orientation ==
                        Orientation.portrait
                        ? 2.2
                        : 1.8,
                  ),

                  itemBuilder: (context, index) {

                    Product p = products[index];

                    return GestureDetector(

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (context) =>
                                ProductDetailPage(
                                  product: p,
                                ),
                          ),
                        );
                      },

                      child: Stack(

                        children: [

                          Container(

                            height: 120,

                            padding:
                            const EdgeInsets.all(10),

                            decoration: BoxDecoration(

                              color: Colors.white,

                              borderRadius:
                              BorderRadius.circular(15),
                            ),

                            child: Row(

                              crossAxisAlignment:
                              CrossAxisAlignment.center,

                              children: [

                                // IMAGE
                                SizedBox(

                                  width: 80,
                                  height: 80,

                                  child: ClipRRect(

                                    borderRadius:
                                    BorderRadius.circular(10),

                                    child: Image.network(

                                      p.image,

                                      fit: BoxFit.cover,

                                      errorBuilder:
                                          (
                                          context,
                                          error,
                                          stackTrace,
                                          ) {

                                        return const Icon(
                                          Icons.image,
                                          size: 40,
                                        );
                                      },
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),

                                // INFO
                                Expanded(

                                  child: Column(

                                    mainAxisAlignment:
                                    MainAxisAlignment.center,

                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                    children: [

                                      Text(

                                        p.name,

                                        maxLines: 1,

                                        overflow:
                                        TextOverflow.ellipsis,

                                        style:
                                        const TextStyle(

                                          fontSize: 16,

                                          fontWeight:
                                          FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Text(

                                        "\$${p.price}",

                                        style:
                                        const TextStyle(

                                          color: Colors.red,

                                          fontSize: 15,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Text(
                                        "Discount: ${p.discountPercent}%",
                                      ),

                                      const SizedBox(height: 5),

                                      Row(

                                        children: [

                                          const Icon(

                                            Icons.star,

                                            color: Colors.amber,

                                            size: 18,
                                          ),

                                          const SizedBox(width: 5),

                                          Text(
                                            "${p.starNumber}",
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // RED DISCOUNT BADGE
                          Positioned(

                            top: 0,
                            right: 0,

                            child: FittedBox(

                              child: Container(

                                padding:
                                const EdgeInsets.symmetric(

                                  horizontal: 6,
                                  vertical: 3,
                                ),

                                decoration: const BoxDecoration(

                                  color: Colors.red,

                                  borderRadius:
                                  BorderRadius.only(

                                    topRight:
                                    Radius.circular(15),

                                    bottomLeft:
                                    Radius.circular(15),
                                  ),
                                ),

                                child: Text(

                                  "-${p.discountPercent}%",

                                  style: const TextStyle(

                                    color: Colors.white,

                                    fontWeight:
                                    FontWeight.bold,

                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      // MENU DƯỚI
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: 0,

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