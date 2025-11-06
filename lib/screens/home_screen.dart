import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/screens/cart_screen.dart';
import 'package:ecommerce_app/screens/product_detail_screen.dart';
import 'package:ecommerce_app/widgets/product_card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ecommerce_app/screens/admin_panel_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _selectedIndex = 0;


  static const Color primaryColor = Colors.blueAccent;
  static const Color accentColor = Colors.white;
  static const Color backgroundColor = Color(0xFFF5F5F5);

  late List<ProductSection> _sections;

  @override
  void initState() {
    super.initState();
    _sections = [
      // Section 1: Jordan Sneaker Collection
      ProductSection(
        collectionName: 'Jordan Sneaker Collection',
        demoProducts: [
          {
            'name': 'Air Jordan 1 Retro',
            'price': 250.00,
            'description': 'Classic Air Jordan 1 Retro sneakers, limited edition.',
            'imageUrl': 'https://tse3.mm.bing.net/th/id/OIP.5WNKTWmCH_c4SnpxB9AGYgHaEX?w=2000&h=1180&rs=1&pid=ImgDetMain&o=7&rm=3',
          },
          {
            'name': 'Air Jordan 4 OG',
            'price': 300.00,
            'description': 'Iconic Air Jordan 4 OG, must-have for collectors.',
            'imageUrl': 'https://th.bing.com/th/id/OIP.8PJ3MwyJ0p48OqDi1Y5o5wHaFR?w=261&h=186&c=7&r=0&o=7&pid=1.7&rm=3',
          },
          {
            'name': 'Air Jordan 11 Concord',
            'price': 350.00,
            'description': 'Air Jordan 11 Concord, timeless and stylish.',
            'imageUrl': 'https://th.bing.com/th/id/OIP.BQeya8ESaMUruex321F8SQHaFM?w=282&h=198&c=7&r=0&o=7&pid=1.7&rm=3',
          },
        ],
        searchQuery: _searchQuery,
      ),
      ProductSection(
        collectionName: 'Collectibles & Memorabilia',
        demoProducts: [
          {
            'name': 'Vintage Comic Book',
            'price': 250.00,
            'description': 'Rare vintage comic from the 1980s, mint condition.',
            'imageUrl': 'https://th.bing.com/th/id/OIP.DcvAfrlQ6amy7ZSs8Hn2lwHaLb?w=201&h=310&c=7&r=0&o=7&pid=1.7&rm=3',
          },
          {
            'name': 'Signed Baseball',
            'price': 400.00,
            'description': 'Official MLB baseball signed by a famous player.',
            'imageUrl': 'https://th.bing.com/th/id/OIP.CIEGWT8IHa7A4GUxij8SCgHaEm?w=304&h=189&c=7&r=0&o=7&pid=1.7&rm=3',
          },
          {
            'name': 'Antique Coin Set',
            'price': 300.00,
            'description': 'Complete antique coin set, collector’s item.',
            'imageUrl': 'https://th.bing.com/th/id/OIP.1g38u7tXPvaVENXUjm0TlAHaHa?w=201&h=201&c=7&r=0&o=7&pid=1.7&rm=3',
          },
        ],
        searchQuery: _searchQuery,
      ),

      // Section 3: Popular Gadgets
      ProductSection(
        collectionName: 'Popular Collectible',
        demoProducts: [
          {
            'name': 'Smartwatch Series 9',
            'price': 500.00,
            'description': 'Latest smartwatch with health tracking and notifications.',
            'imageUrl': 'https://th.bing.com/th/id/OIP.MXP1Ft9bsIwT_Us3OCUzjwHaFm?w=247&h=187&c=7&r=0&o=7&pid=1.7&rm=3',
          },
          {
            'name': 'Wireless Earbuds Pro',
            'price': 200.00,
            'description': 'High-quality wireless earbuds with noise cancellation.',
            'imageUrl': 'https://th.bing.com/th/id/OIP.W2uMzjsyyGuo49z_EBx37wHaHa?w=199&h=199&c=7&r=0&o=7&pid=1.7&rm=3',
          },
          {
            'name': 'Portable Bluetooth Speaker',
            'price': 150.00,
            'description': 'Compact speaker with powerful sound and battery life.',
            'imageUrl': 'https://tse1.mm.bing.net/th/id/OIP.3O1e9S2LI-rvg65xCBf_qAHaE6?rs=1&pid=ImgDetMain&o=7&rm=3',
          },
        ],
        searchQuery: _searchQuery,
      ),
    ];
  }

  void _logout() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/login');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Logged out successfully")),
      );
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _sections.map((section) => ProductSection(
          collectionName: section.collectionName,
          demoProducts: section.demoProducts,
          searchQuery: _searchQuery,
        )).toList(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Collectibles',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: 'Memorabilia',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Rare Finds',
          ),
        ],
      ),
    );
  }


  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        'Collectibles & Memorabilia Store',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      ),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [primaryColor, accentColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Search products...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ),
      actions: [
        Consumer<CartProvider>(
          builder: (context, cart, child) {
            return Badge(
              label: Text(cart.itemCount.toString()),
              isLabelVisible: cart.itemCount > 0,
              child: IconButton(
                icon: const Icon(Icons.shopping_basket),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const CartScreen(),
                    ),
                  );
                },
              ),
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: _logout,
        ),
      ],
    );
  }
}

class ProductSection extends StatefulWidget {
  final String collectionName;
  final List<Map<String, dynamic>> demoProducts;
  final String searchQuery;

  const ProductSection({
    required this.collectionName,
    required this.demoProducts,
    required this.searchQuery,
    super.key,
  });

  @override
  State<ProductSection> createState() => _ProductSectionState();
}

class _ProductSectionState extends State<ProductSection> {
  late final CollectionReference _productsCollection;

  @override
  void initState() {
    super.initState();
    _productsCollection = FirebaseFirestore.instance.collection(widget.collectionName);
  }

  List<Map<String, dynamic>> _filterProducts(List<Map<String, dynamic>> products) {
    if (widget.searchQuery.isEmpty) return products;
    return products.where((product) =>
        product['name'].toString().toLowerCase().contains(widget.searchQuery)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {});
      },
      child: StreamBuilder<QuerySnapshot>(
        stream: _productsCollection.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildShimmerLoading();
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text(
                    'Failed to load products. Please try again.',
                    style: TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => setState(() {}),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
            final products = snapshot.data!.docs
                .map((doc) => doc.data() as Map<String, dynamic>)
                .toList();
            final filteredProducts = _filterProducts(products);
            return _buildProductGrid(filteredProducts, isFirestore: true);
          }

          // Fallback to demo products if no Firestore data
          final filteredDemo = _filterProducts(widget.demoProducts);
          return Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Demo Products (No data available)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              Expanded(child: _buildProductGrid(filteredDemo, isFirestore: false)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2, // Responsive
        childAspectRatio: 0.8, // Adjusted for better card fit
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: 6, // Show 6 shimmer placeholders
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductGrid(List<Map<String, dynamic>> products, {required bool isFirestore}) {
    if (products.isEmpty) {
      return const Center(
        child: Text(
          'No products found matching your search.',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2, // Responsive
        childAspectRatio: 0.8, // Better proportions
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          productData: product,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailScreen(
                  productData: product,
                  productId: isFirestore ? '${widget.collectionName}_${index}' : 'demo_${widget.collectionName}_${index + 1}',
                ),
              ),
            );
          },
        );
      },
    );
  }
}