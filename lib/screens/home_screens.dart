import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:slicing_shopping_figma/core.dart';
import '../services/services_grocery.dart';
import '../screens/detail_product_screen.dart';
import '../utils/http_client.dart';

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({Key? key}) : super(key: key);

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  @override
  Widget build(BuildContext context) {
    // Get screen size
    final size = MediaQuery.of(context).size;
    final padding = MediaQuery.of(context).padding;
    final screenHeight = size.height - padding.top - padding.bottom;
    final screenWidth = size.width;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: const Icon(Icons.menu, size: 24.0),
        backgroundColor: const Color(0xff06AB8D),
        title: Text(
          "Home",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        actions: [
          const Icon(Icons.message, size: 24.0, color: Colors.white),
          SizedBox(width: screenWidth * 0.06),
          Stack(
            children: const [
              Align(
                alignment: Alignment.center,
                child: Icon(
                  Icons.notifications_outlined,
                  size: 30.0,
                  color: Colors.white,
                ),
              ),
              Positioned(
                top: 8,
                right: 0,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Text("2", style: TextStyle(fontSize: 10)),
                ),
              ),
            ],
          ),
          SizedBox(width: screenWidth * 0.06),
          Stack(
            children: const [
              Align(
                alignment: Alignment.center,
                child: Icon(
                  Icons.shopping_cart_outlined,
                  size: 30.0,
                  color: Colors.white,
                ),
              ),
              Positioned(
                top: 8,
                right: 0,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Text("2", style: TextStyle(fontSize: 10)),
                ),
              ),
            ],
          ),
          SizedBox(width: screenWidth * 0.06),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: screenHeight * 0.15,
              width: screenWidth,
              decoration: const BoxDecoration(color: Color(0xff06AB8D)),
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.06,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 24.0,
                          color: Colors.white,
                        ),
                        SizedBox(width: screenWidth * 0.04),
                        Expanded(
                          child: Text(
                            "St 394 Jackson, New york  United Status",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.normal,
                              fontSize: 13,
                              color: Colors.white,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.01,
                      horizontal: screenWidth * 0.03,
                    ),
                    margin: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.05,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(width: 1.0, color: Colors.grey[400]!),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: screenWidth * 0.05),
                        Expanded(
                          child: TextFormField(
                            initialValue: null,
                            decoration: InputDecoration.collapsed(
                              filled: true,
                              fillColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              hintText: "Search product here",
                              hintStyle: GoogleFonts.poppins(
                                fontWeight: FontWeight.normal,
                                fontSize: 13,
                                color: const Color(0xff5F6E7C),
                              ),
                            ),
                            onFieldSubmitted: (value) {},
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(screenWidth * 0.02),
                          child: const Icon(Icons.search),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: screenWidth,
              decoration: const BoxDecoration(color: Colors.white),
              child: Column(
                children: [
                  SizedBox(height: screenHeight * 0.02),
                  SizedBox(
                    height: screenHeight * 0.1,
                    width: screenWidth,
                    child: ListView.builder(
                      itemCount: GroceryServices.menuCategory.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        var item = GroceryServices.menuCategory[index];
                        return Container(
                          margin: EdgeInsets.only(left: screenWidth * 0.06),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: screenWidth * 0.06,
                                backgroundColor: Colors.white,
                                child: Image.asset(
                                  "${item['image']}",
                                  width: screenWidth * 0.08,
                                  height: screenWidth * 0.08,
                                  fit: BoxFit.fitHeight,
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.01),
                              Text(
                                "${item['name']}",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  SizedBox(
                    height: screenHeight * 0.15,
                    child: ListView.builder(
                      itemCount: GroceryServices.banner.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        var item = GroceryServices.banner[index];
                        return Container(
                          height: screenHeight * 0.15,
                          width: screenWidth * 0.7,
                          margin: EdgeInsets.only(left: screenWidth * 0.07),
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage("$item"),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  Container(
                    height: screenHeight * 0.03,
                    margin: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.05,
                    ),
                    child: Row(
                      children: [
                        Text(
                          "New Product",
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "See All",
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff1CB069),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.03,
                    ),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: screenHeight * 0.02,
                        crossAxisSpacing: screenWidth * 0.02,
                        childAspectRatio:
                            (screenWidth * 0.4) / (screenHeight * 0.25),
                      ),
                      itemCount: GroceryServices.products.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        var item = GroceryServices.products[index];
                        double discount = (item['price'] * 10) / 100;
                        double totalDiscount = item['price'] - discount;
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailProductView(item: item),
                              ),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.01,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xffFFFDFD),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: screenHeight * 0.12,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "${item['photo']}",
                                        headers: const {'Accept': '*/*'},
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(16.0),
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                Container(
                                  margin: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.03,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${item['product_name']}",
                                        style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: screenHeight * 0.01),
                                      Row(
                                        children: [
                                          Text(
                                            "${item['category']}",
                                            style: GoogleFonts.poppins(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xff8B9E9E),
                                            ),
                                          ),
                                          const Spacer(),
                                          const Icon(
                                            Icons.star,
                                            size: 14.0,
                                            color: Colors.orange,
                                          ),
                                          Text(
                                            "4.5",
                                            style: GoogleFonts.poppins(
                                              fontSize: 13,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.black,
                                            ),
                                          ),
                                          SizedBox(width: screenWidth * 0.05),
                                        ],
                                      ),
                                      SizedBox(height: screenHeight * 0.01),
                                      Row(
                                        children: [
                                          Text(
                                            "\$${item['price']}",
                                            style: GoogleFonts.poppins(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xff02A88A),
                                            ),
                                          ),
                                          SizedBox(width: screenWidth * 0.02),
                                          Text(
                                            "\$${totalDiscount.toStringAsFixed(2)}",
                                            style: GoogleFonts.poppins(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal,
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              color: const Color(0xffF25822),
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
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
