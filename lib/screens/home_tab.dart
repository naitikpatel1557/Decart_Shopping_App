import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/database_service.dart';
import '../utils/responsive_layout.dart';
import 'category_product_screen.dart';
import 'product_details_screen.dart';
import 'search_screen.dart';

class HomeTab extends StatefulWidget {
  final Set<String> wishlistIds;
  final Function(String, String) onToggleWishlist;
  final VoidCallback onSeeAllCategories;

  const HomeTab({
    super.key,
    required this.wishlistIds,
    required this.onToggleWishlist,
    required this.onSeeAllCategories, required void Function() onNavigateToCategories,
  });

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final Color brandColor = const Color(0xFF0F4C5C);
  final DatabaseService _databaseService = DatabaseService();
  final PageController _bannerController = PageController();
  int _currentBanner = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'tag': 'BEAUTY CARE',
      'title': 'FLAT 40% OFF',
      'subtitle': 'Organic Serums & Creams',
      'colors': [const Color(0xFF134E4A), const Color(0xFFD97706)],
    },
    {
      'tag': 'HOME & KITCHEN',
      'title': 'UP TO 50% OFF',
      'subtitle': 'Premium Stainless Steel Essentials',
      'colors': [const Color(0xFF0F4C5C), const Color(0xFF0284C7)],
    },
  ];

  final List<Map<String, String>> _quickCategories = const [
    {
      'name': 'Home & Kitchen',
      'image':
          'https://images.unsplash.com/photo-1556911220-bff31c812dba?w=400&q=80',
    },
    {
      'name': 'Health & Personal Care',
      'image':
          'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=400&q=80',
    },
    {
      'name': 'Office Product',
      'image':
          'https://images.unsplash.com/photo-1497215728101-856f4ea42174?w=400&q=80',
    },
    {
      'name': 'Electronics',
      'image':
          'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=400&q=80',
    },
    {
      'name': 'Fashion & Apparel',
      'image':
          'https://images.unsplash.com/photo-1445205170230-053b83016050?w=400&q=80',
    },
    {
      'name': 'Beauty & Personal Care',
      'image':
          'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400&q=80',
    },
  ];

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveContainer.isDesktop(context);
    final bool isMobile = ResponsiveContainer.isMobile(context);
    final double horizontalPad = isDesktop ? 24 : 16;

    return SingleChildScrollView(
      child: ResponsiveContainer(
        maxWidth: 1280,
        padding: EdgeInsets.symmetric(horizontal: horizontalPad, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. RESPONSIVE SEARCH BAR
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SearchScreen(
                            wishlistIds: widget.wishlistIds,
                            onToggleWishlist: widget.onToggleWishlist, searchQuery: '',
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: Colors.grey.shade500,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Search trending products...',
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  height: 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandColor,
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 24,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SearchScreen(
                            wishlistIds: widget.wishlistIds,
                            onToggleWishlist: widget.onToggleWishlist, searchQuery: '',
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Search',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 2. RESPONSIVE HERO PROMO BANNER
            SizedBox(
              height: isDesktop ? 240 : (isMobile ? 175 : 210),
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _bannerController,
                    itemCount: _banners.length,
                    onPageChanged: (idx) =>
                        setState(() => _currentBanner = idx),
                    itemBuilder: (context, index) {
                      final banner = _banners[index];
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isDesktop ? 40 : 22,
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: banner['colors'] as List<Color>,
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      banner['tag'] as String,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    banner['title'] as String,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: isDesktop ? 32 : 22,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    banner['subtitle'] as String,
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: isDesktop ? 14 : 12,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFF43F5E),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 10,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                    ),
                                    onPressed: widget.onSeeAllCategories,
                                    icon: const Text(
                                      'Shop Now',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                    label: const Icon(
                                      Icons.arrow_forward,
                                      size: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (!isMobile)
                              Expanded(
                                flex: 2,
                                child: Center(
                                  child: Transform.rotate(
                                    angle: 0.14,
                                    child: Container(
                                      width: 110,
                                      height: 140,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: Colors.white38,
                                          width: 1.5,
                                        ),
                                        color: Colors.white.withOpacity(0.08),
                                      ),
                                      child: const Text(
                                        'DECÁRT',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                  Positioned(
                    bottom: 12,
                    right: 16,
                    child: Row(
                      children: List.generate(_banners.length, (i) {
                        final bool active = i == _currentBanner;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(left: 5),
                          width: active ? 18 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: active ? Colors.white : Colors.white54,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 3. RESPONSIVE CATEGORIES SECTION
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 18,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF59E0B),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'CATEGORIES',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
                TextButton.icon(
                  onPressed: widget.onSeeAllCategories,
                  icon: const Text(
                    'See All',
                    style: TextStyle(color: Colors.black87, fontSize: 13),
                  ),
                  label: const Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: isDesktop ? 130 : 112,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _quickCategories.length,
                separatorBuilder: (_, __) =>
                    SizedBox(width: isDesktop ? 32 : 18),
                itemBuilder: (context, index) {
                  final cat = _quickCategories[index];
                  final double circleSize = isDesktop ? 84 : 68;

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CategoryProductsScreen(
                            categoryName: cat['name']!,
                            wishlistIds: widget.wishlistIds,
                            onToggleWishlist: widget.onToggleWishlist,
                          ),
                        ),
                      );
                    },
                    child: SizedBox(
                      width: isDesktop ? 110 : 86,
                      child: Column(
                        children: [
                          Container(
                            width: circleSize,
                            height: circleSize,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey.shade200,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.06),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Image.network(
                                cat['image']!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.category,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            cat['name']!,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // 4. RESPONSIVE FEATURED PRODUCTS GRID
            Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'FEATURED PRODUCTS',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            StreamBuilder<List<Product>>(
              stream: _databaseService.getProducts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final products = snapshot.data ?? [];
                if (products.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: Text('No products available yet.'),
                    ),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 240,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.68,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    final isFav = widget.wishlistIds.contains(product.id);

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailsScreen(
                              product: product,
                              wishlistIds: widget.wishlistIds,
                              onToggleWishlist: widget.onToggleWishlist,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 6,
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                    child: Container(
                                      width: double.infinity,
                                      color: Colors.grey.shade50,
                                      padding: const EdgeInsets.all(8),
                                      child: Image.network(
                                        product.imageUrls.isNotEmpty
                                            ? product.imageUrls[0]
                                            : '',
                                        fit: BoxFit.contain,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(
                                          Icons.image_not_supported,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: () {
                                        widget.onToggleWishlist(
                                          product.id,
                                          product.name,
                                        );
                                        setState(() {});
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.1,
                                              ),
                                              blurRadius: 4,
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          isFav
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          color: isFav
                                              ? Colors.pinkAccent
                                              : Colors.grey.shade600,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      product.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        height: 1.25,
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '₹${product.price.toInt()}',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: brandColor,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          product.inStock
                                              ? 'In Stock'
                                              : 'Out of Stock',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: product.inStock
                                                ? const Color(0xFF059669)
                                                : Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
