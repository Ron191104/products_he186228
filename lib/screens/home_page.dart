import 'package:flutter/material.dart';

import '../dao/product_dao.dart';
import '../model/product.dart';
import 'product_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final List<Product> allProducts = ProductDAO.getAllProduct();

  List<Product> filteredProducts = [];

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    filteredProducts = allProducts;
  }

  void searchProduct(String keyword) {

    setState(() {

      filteredProducts = allProducts.where((product) {

        return product.name
            .toLowerCase()
            .contains(keyword.toLowerCase());

      }).toList();

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey[200],

      appBar: AppBar(

        backgroundColor: Colors.blue,

        title: const Text(
          "Products",
          style: TextStyle(color: Colors.white),
        ),

        centerTitle: true,
      ),

      body: Column(

        children: [

          // SEARCH
          Padding(

            padding: const EdgeInsets.all(10),

            child: TextField(

              onChanged: searchProduct,

              decoration: InputDecoration(

                hintText: "Search",

                prefixIcon: const Icon(Icons.search),

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          // PRODUCT LIST
          Expanded(

            child: OrientationBuilder(

              builder: (context, orientation) {

                return GridView.builder(

                  padding: const EdgeInsets.all(10),

                  itemCount: filteredProducts.length,

                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(

                    crossAxisCount:
                    orientation == Orientation.portrait
                        ? 1
                        : 2,

                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,

                    childAspectRatio:
                    orientation == Orientation.portrait
                        ? 2.8
                        : 2.0,
                  ),

                  itemBuilder: (context, index) {

                    Product p = filteredProducts[index];

                    return InkWell(

                      onTap: () async {

                        setState(() {
                          selectedIndex = 1;
                        });

                        await Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (context) =>
                                ProductDetailPage(product: p),
                          ),
                        );

                        setState(() {
                          selectedIndex = 0;
                        });
                      },

                      child: Stack(

                        children: [

                          Container(

                            width: double.infinity,

                            padding: const EdgeInsets.all(10),

                            decoration: BoxDecoration(

                              color: Colors.white,

                              borderRadius:
                              BorderRadius.circular(15),
                            ),

                            child: Row(

                              children: [

                                // IMAGE
                                ClipRRect(

                                  borderRadius:
                                  BorderRadius.circular(10),

                                  child: Image.network(

                                    p.image,

                                    width: 90,
                                    height: 90,

                                    fit: BoxFit.cover,
                                  ),
                                ),

                                const SizedBox(width: 15),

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

                                        style: const TextStyle(

                                          fontSize: 22,

                                          fontWeight:
                                          FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 8),

                                      Text(

                                        "\$${p.price}",

                                        style: const TextStyle(

                                          color: Colors.red,

                                          fontSize: 20,

                                          fontWeight:
                                          FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Text(
                                        "Discount: ${p.discountPercent}%",
                                        style: const TextStyle(
                                          fontSize: 16,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Row(

                                        children: [

                                          const Icon(
                                            Icons.star,
                                            color: Colors.amber,
                                          ),

                                          const SizedBox(width: 5),

                                          Text(
                                            "${p.starNumber}",
                                            style: const TextStyle(
                                              fontSize: 16,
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

                          // RED DISCOUNT TAG
                          Positioned(

                            right: 0,
                            top: 0,

                            child: Container(

                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration: const BoxDecoration(

                                color: Colors.red,

                                borderRadius: BorderRadius.only(

                                  topRight: Radius.circular(15),

                                  bottomLeft: Radius.circular(15),
                                ),
                              ),

                              child: Text(

                                "-${p.discountPercent}%",

                                style: const TextStyle(

                                  color: Colors.white,

                                  fontWeight: FontWeight.bold,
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

      // BOTTOM MENU
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: selectedIndex,

        selectedItemColor: Colors.blue,

        onTap: (index) {

          setState(() {
            selectedIndex = index;
          });

        },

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