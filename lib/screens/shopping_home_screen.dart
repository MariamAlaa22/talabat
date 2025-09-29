// lib/screens/shopping_home_screen.dart

import 'package:flutter/material.dart';

class ShoppingHomePage extends StatelessWidget {
  const ShoppingHomePage({super.key});

  // البيانات: (لإضافة أسعار مختلفة وعروض)
  final List<Map<String, dynamic>> _products = const [
    {'name': 'Strawberry', 'path': 'assets/images/strawberry.jpg', 'price': 25.50},
    {'name': 'Tomatos', 'path': 'assets/images/tomatos.jpg', 'price': 12.99},
    {'name': 'Carrots', 'path': 'assets/images/carrots.jpg', 'price': 8.75},
    {'name': 'Plum', 'path': 'assets/images/plum.jpg', 'price': 35.00},
    {'name': 'Pineapple', 'path': 'assets/images/pineapple.jpg', 'price': 42.00},
    {'name': 'Limon', 'path': 'assets/images/limon.jpg', 'price': 15.25},
    {'name': 'Kiwi', 'path': 'assets/images/kiwi.jpg', 'price': 29.50},
    {'name': 'Crump', 'path': 'assets/images/crump.jpg', 'price': 19.99},
    {'name': 'Avocado', 'path': 'assets/images/avocado.jpg', 'price': 55.00},
  ];
  
  final List<Map<String, dynamic>> _hotOffers = const [
    {'image': 'assets/images/offers.jpg', 'discount': '25% OFF', 'description': 'Save big on dairy products this week!'},
    {'image': 'assets/images/offers.jpg', 'discount': '50% OFF', 'description': 'Half price on all frozen vegetables and fruits.'},
    {'image': 'assets/images/offers.jpg', 'discount': '15% OFF', 'description': 'Special discount on all bakery items.'},
    {'image': 'assets/images/offers.jpg', 'discount': '30% OFF', 'description': 'Buy one get one free on selected beverages.'},
    {'image': 'assets/images/offers.jpg', 'discount': '10% OFF', 'description': 'Extra discount for loyal customers.'},
  ];

  // A. PageView: Featured Products (Slides)
  Widget _buildFeaturedPageView() {
    // قائمة بمسارات صور الـ Slides
    final List<String> sliderAssetPaths = const [
      'assets/images/bags.jpg', 
      'assets/images/shopping_cart.jpg', 
      'assets/images/supermarket_offers.jpg', 
    ];

    return SizedBox(
      height: 200, 
      child: PageView.builder(
        itemCount: sliderAssetPaths.length,
        itemBuilder: (context, index) {
          final String assetPath = sliderAssetPaths[index]; 
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15.0),
              child: Image.asset( 
                assetPath,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  // B. GridView: All Products
  Widget _buildProductGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(), 
        shrinkWrap: true, 
        itemCount: 6, // عرض أول 6 منتجات فقط
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.7, 
        ),
        itemBuilder: (context, index) {
          return _buildProductCard(context, _products[index]); 
        },
      ),
    );
  }

  // دالة بناء بطاقة المنتج (Product Card)
  Widget _buildProductCard(BuildContext context, Map<String, dynamic> product) {
    // استخلاص اسم المنتج والسعر والمسار
    final String assetPath = product['path'];
    final double price = product['price'];
    final String productName = product['name'];

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الصورة
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.asset( 
              assetPath, 
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          
          // العنوان
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
            child: Text(
              productName, // ✅ اسم المنتج الصحيح (من الـ Data)
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ), 
          ),
          
          // السعر
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text(
              '\$${price.toStringAsFixed(2)}', // ✅ سعر مختلف ومُنسق
              style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold), // ✅ اللون الأخضر
            ),
          ),
          
          // زر Add to Cart مع SnackBar
          const Spacer(), 
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: const Icon(Icons.shopping_cart_outlined, color: Colors.teal), // ✅ اللون الأخضر
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Item added to the cart') 
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // C. ListView.builder: Hot Offers section (بـ Percentage)
  Widget _buildHotOffersList(BuildContext context) {
    return SizedBox(
      height: 180, 
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(), 
        itemCount: _hotOffers.length, 
        itemBuilder: (context, index) {
          final offer = _hotOffers[index];
          
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0, left: 16, right: 16),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.teal.shade50, // ✅ لون خفيف
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.teal.shade100)
              ),
              child: Row(
                children: [
                  // 1. صورة العرض
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset( 
                      offer['image'], 
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 15),
                  // 2. وصف العرض + Percentage
                  Expanded( 
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offer['discount'], // ✅ نسبة الخصم
                          style: const TextStyle(
                            fontSize: 18, 
                            fontWeight: FontWeight.bold, 
                            color: Colors.red 
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          offer['description'], 
                          style: const TextStyle(fontSize: 14),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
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
    );
  }

  // الـ Build الأساسي للصفحة
// lib/screens/shopping_home_screen.dart
// ... (باقي الكود والـ functions زي ما هي)

  // الـ Build الأساسي للصفحة
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Products'), 
        backgroundColor: Colors.teal, 
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.only(top: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 1. Featured Products
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Featured Products', 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 10),
            _buildFeaturedPageView(), 
            
            const SizedBox(height: 30),

            // 2. All Products
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'All Products', 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 10),
            _buildProductGrid(context),

            const SizedBox(height: 30),

            // 3. Hot Offers
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Hot Offers', 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 10),
            _buildHotOffersList(context),

            // ✅ الحل الأكيد: زيادة المساحة الفارغة في النهاية
            // يجب أن تضمن هذه المساحة أن آخر عنصر يتم سحبه لأعلى بالكامل
            const SizedBox(height: 80), 
          ],
        ),
      ),
    );
  }
}