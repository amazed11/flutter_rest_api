import 'package:flutter/material.dart';
import 'package:flutter_api_practice/models/product_response_model.dart';
import 'package:flutter_api_practice/services/api_services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoading = false;
  List<ProductResponseModel>? products = [];

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  _fetchProducts() async {
    setState(() {
      isLoading = true;
    });
    products = await ApiServices.fetchProducts();
    setState(() {
      isLoading = false;
    });
  }

  _retryProducts() {
    _fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Column(
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Our Featured Products"),
                  Text("Get your desired products from here"),
                ],
              ),
              Spacer(),
              TextButton(onPressed: () {}, child: Text("See All")),
            ],
          ),

          SizedBox(height: 20),

          //products listview horizontal
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : (products?.isEmpty ?? true) || products == null
                ? Column(
                    children: [
                      Text("No products found"),
                      IconButton.outlined(
                        onPressed: _retryProducts,
                        icon: Icon(Icons.refresh),
                      ),
                    ],
                  )
                : RefreshIndicator(
                    onRefresh: () async {
                      await _fetchProducts();
                    },
                    child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        final product = products![index];
                        return ListTile(
                          leading: Image.network(
                            product.image,
                            width: 50,
                            height: 50,
                          ),
                          title: Text(product.title),
                          subtitle: Text("\$${product.price}"),
                        );
                      },
                      itemCount: products?.length,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
