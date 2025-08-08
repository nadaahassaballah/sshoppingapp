import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List<String> imagePaths = [
    'assets/images/A.jpeg',
    'assets/images/B.jpeg',
    'assets/images/C.jpeg',
    'assets/images/D.jpeg',
    'assets/images/E.jpeg',
    'assets/images/F.jpeg',
    'assets/images/G.jpeg',
    'assets/images/H.jpeg',
    'assets/images/Z.jpeg',
    'assets/images/Y.jpeg',
    'assets/images/K.jpeg',
    'assets/images/L.jpeg',
    'assets/images/M.jpeg',
    'assets/images/N.jpeg',
    'assets/images/U.jpeg',
    'assets/images/P.jpeg',
    'assets/images/Q.jpeg',
    'assets/images/U.jpeg',
    'assets/images/W.jpeg',
    'assets/images/X.jpeg',
  ];

  final List<String> productNames = [
    'shelam',
    'elf',
    'tool',
    'NARS',
    'Concealer',
    'BLUSH',
    'Lipgloss',
    'rare beauty',
    'lip oil',
    'fenty beauty',
    'rare beauty',
    'high sky',
    'mascara',
    'Lip Liner',
    'Maybelline',
    'elf',
    'lip oil',
    'mascara',
    'foundation',
    '******',
  ];

  final List<double> prices = List.generate(20, (index) => (index + 1) * 15.0);

  final List<int> cart = [];

  // Offer data
  final List<Map<String, String>> offers = [
    {
      'image': 'assets/images/A.jpeg',
      'title': '50% Off Electronics',
      'desc': 'Limited time offer on all tech gadgets',
      'label': '50% OFF',
    },
    {
      'image': 'assets/images/B.jpeg',
      'title': 'Free Shipping Weekend',
      'desc': 'No delivery charges on orders above \$50',
      'label': 'FREE SHIP',
    },
    {
      'image': 'assets/images/C.jpeg',
      'title': 'Buy 2 Get 1 Free',
      'desc': 'On selected accessories and peripherals',
      'label': 'B2G1',
    },
    {
      'image': 'assets/images/D.jpeg',
      'title': 'Student Discount',
      'desc': 'Extra 20% off with valid student ID',
      'label': '20% OFF',
    },
    {
      'image': 'assets/images/E.jpeg',
      'title': 'Bundle Deals',
      'desc': 'Save more when you buy complete setups',
      'label': 'BUNDLE',
    },
  ];

  void addToCart(int index) {
    setState(() {
      cart.add(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${productNames[index]} added to cart 🛒'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("our products", style: TextStyle(color: Colors.white)),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: const Color.fromARGB(255, 240, 173, 195),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            Text(
              "Featured Product",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 127, 97, 8),
              ),
            ),
            SizedBox(
              height: 250,
              child: PageView.builder(
                itemCount: 3,
                controller: PageController(viewportFraction: 0.8),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.asset(
                            imagePaths[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          productNames[index],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${prices[index]} EGP',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Shop our collections",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 127, 97, 8),
              ),
            ),
            SizedBox(
              height: imagePaths.length * 180,
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemCount: imagePaths.length,
                itemBuilder: (BuildContext context, int index) {
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.asset(
                            imagePaths[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          productNames[index],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${prices[index]} EGP',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        const SizedBox(height: 5),
                        ElevatedButton.icon(
                          onPressed: () => addToCart(index),
                          icon: Icon(Icons.add_shopping_cart),
                          label: Text('Add to Cart'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink[200],
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            textStyle: TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Hot Offers 🔥',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 600,
              child: ListView.builder(
                itemCount: offers.length,
                itemBuilder: (context, index) {
                  final offer = offers[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 32),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 20,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  offer['title'] ?? '',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  offer['desc'] ?? '',
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.purple,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              offer['label'] ?? '',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              offer['image'] ?? '',
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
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
    );
  }
}
