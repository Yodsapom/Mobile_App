import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

const red = Color(0xFFE60012);

class Product {
  final String name, category;
  final int price;
  const Product(this.name, this.category, this.price);
}

const products = [
  Product('U Crew Neck T-Shirt (Light Gray)', 'Men', 590),
  Product('Ribbed Crew Neck T-Shirt (Black)', 'Men', 390),
  Product('Crew Neck T-Shirt (White)', 'Men', 390),
  Product('Crew Neck T-Shirt (Navy)', 'Men', 390),
  Product('Henley Neck T-Shirt (Navy)', 'Men', 590),
  Product('Henley Neck T-Shirt (Olive)', 'Men', 590),
  Product('Crew Neck T-Shirt (Red)', 'Men', 390),
  Product('Layered Look T-Shirt (Green)', 'Men', 590),
  Product('Crew Neck T-Shirt (Light Pink)', 'Men', 390),
  Product('Raglan Sleeve T-Shirt (Orange)', 'Men', 590),
  Product('Crew Neck T-Shirt (Heather Dark Green)', 'Men', 590),
  Product('Crew Neck T-Shirt (Light Blue)', 'Men', 390),
  Product('Oversized T-Shirt (Pink)', 'Men', 590),
  Product('Oversized T-Shirt (Olive)', 'Men', 590),
  Product('U Crew Neck T-Shirt (Red)', 'Men', 390),
  Product('U Crew Neck T-Shirt (Beige)', 'Men', 390),
  Product('Crew Neck T-Shirt (Heather Black)', 'Men', 390),
  Product('Slim Crew Neck T-Shirt (White)', 'Men', 390),
  Product('Striped T-Shirt (Green)', 'Men', 590),
  Product('Oversized T-Shirt (Light Blue)', 'Men', 590),
];

String imagePath(int i) =>
    'assets/images/uniqlo_${(i + 1).toString().padLeft(2, '0')}.png';

// จำกัดความกว้างให้ดูสวยเหมือนแอปมือถือเมื่อเปิดบนจอใหญ่
Widget phoneWidth(Widget child) => Center(
      child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480), child: child),
    );

Widget productImage(int i) => AspectRatio(
      aspectRatio: 1,
      child: Container(
        color: const Color(0xFFF4F4F4),
        child: Image.asset(imagePath(i), fit: BoxFit.contain),
      ),
    );

const priceStyle =
    TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: red);
const nameStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.w600);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Uniqlo App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: red),
        home: const ProductListPage(),
      );
}

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  int cartCount = 0;

  void addToCart() => setState(() => cartCount++);

  void openDetail(int i) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(backgroundColor: Colors.white),
          body: phoneWidth(ListView(
            children: [
              productImage(i),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(products[i].name, style: nameStyle),
                    const SizedBox(height: 8),
                    Text('฿${products[i].price}', style: priceStyle),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                            backgroundColor: red,
                            padding: const EdgeInsets.all(18)),
                        onPressed: () {
                          addToCart();
                          Navigator.pop(context);
                        },
                        child: const Text('เพิ่มลงตะกร้า'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      appBar: AppBar(
        backgroundColor: red,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('UNIQLO',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Badge(
              label: Text('$cartCount'),
              backgroundColor: Colors.black,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ],
      ),
      body: phoneWidth(ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, i) => Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 20),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => openDetail(i),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                productImage(i),
                ListTile(
                  title: Text(products[i].name, style: nameStyle),
                  subtitle: Text('฿${products[i].price}', style: priceStyle),
                  trailing: IconButton.filled(
                    tooltip: 'เพิ่มลงตะกร้า',
                    style: IconButton.styleFrom(backgroundColor: red),
                    icon: const Icon(Icons.add_shopping_cart),
                    onPressed: addToCart,
                  ),
                ),
              ],
            ),
          ),
        ),
      )),
    );
  }
}
