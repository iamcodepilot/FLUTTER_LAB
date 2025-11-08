import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MobileListScreen(),
    );
  }
}

class MobileListScreen extends StatefulWidget {
  @override
  _MobileListScreenState createState() => _MobileListScreenState();
}

class _MobileListScreenState extends State<MobileListScreen> {
  // List of mobiles (title, subtitle, price, image from the web)
  List<Map<String, dynamic>> mobiles = [
    {
      "title": "iPhone 14 Pro",
      "subtitle": "Apple flagship",
      "price": 129999,
      "image":
          "https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/iphone-14-pro-finish-select-202209-6-1inch-deeppurple?wid=940&hei=1112&fmt=png-alpha&.v=1660753619946",
    },
    {
      "title": "Samsung Galaxy S23 Ultra",
      "subtitle": "Best camera phone",
      "price": 124999,
      "image":
          "https://images.samsung.com/is/image/samsung/p6pim/levant/2302/gallery/levant-galaxy-s23-ultra-s918-sm-s918bzgcmea-534192177",
    },
    {
      "title": "OnePlus 11 5G",
      "subtitle": "Premium flagship killer",
      "price": 61999,
      "image":
          "https://image01.oneplus.net/shop/202301/05/1-m00-3a-3b-rb8bwmqekjyaaxybaaffmyu5edk697.png",
    },
    {
      "title": "Google Pixel 7 Pro",
      "subtitle": "Best stock Android",
      "price": 84999,
      "image":
          "https://lh3.googleusercontent.com/d/1j8D9lOqIr2-kI9ySn_jFF3RYwGBI5ODp=w1000",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mobile Store"),
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView.separated(
        itemCount: mobiles.length,
        separatorBuilder: (context, index) => Divider(),
        itemBuilder: (context, index) {
          final mobile = mobiles[index];
          return ListTile(
            leading: Image.network(
              mobile["image"],
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image, size: 50, color: Colors.grey),
            ),
            title: Text(
              mobile["title"],
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(mobile["subtitle"]),
            trailing: SizedBox(
              width: 100, // Prevent overflow
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "₹${mobile["price"]}",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        mobiles.removeAt(index); // dynamically remove
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "${mobile["title"]} bought successfully!",
                          ),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Text("Buy", style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
