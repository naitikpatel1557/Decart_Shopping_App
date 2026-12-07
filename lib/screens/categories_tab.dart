import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/responsive_layout.dart';
import 'category_product_screen.dart';

class CategoriesTab extends StatelessWidget {
  final Set<String>? wishlistIds;
  final Function(String, String)? onToggleWishlist;

  const CategoriesTab({
    super.key,
    this.wishlistIds,
    this.onToggleWishlist,
  });

  final List<Map<String, String>> _defaultCategories = const [
    {
      'name': 'Home & Kitchen',
      'image':
          'https://images.unsplash.com/photo-1556911220-bff31c812dba?w=600&q=80',
    },
    {
      'name': 'Health & Personal Care',
      'image':
          'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=600&q=80',
    },
    {
      'name': 'Office Product',
      'image':
          'https://images.unsplash.com/photo-1497215728101-856f4ea42174?w=600&q=80',
    },
    {
      'name': 'Electronics',
      'image':
          'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=600&q=80',
    },
    {
      'name': 'Fashion & Apparel',
      'image':
          'https://images.unsplash.com/photo-1445205170230-053b83016050?w=600&q=80',
    },
    {
      'name': 'Beauty & Personal Care',
      'image':
          'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=600&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveContainer.isDesktop(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: ResponsiveContainer(
        maxWidth: 1280,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                isDesktop ? 24 : 16,
                20,
                isDesktop ? 24 : 16,
                16,
              ),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 20,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF59E0B),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'ALL CATEGORIES',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            StreamBuilder<QuerySnapshot>(
              stream:
                  FirebaseFirestore.instance.collection('categories').snapshots(),
              builder: (context, snapshot) {
                final List<Map<String, String>> categories =
                    List.from(_defaultCategories);

                if (snapshot.hasData) {
                  for (var doc in snapshot.data!.docs) {
                    final data = doc.data() as Map<String, dynamic>;
                    final name = (data['name'] ?? '').toString().trim();
                    final image =
                        (data['imageUrl'] ?? data['image'] ?? '').toString();
                    if (name.isNotEmpty &&
                        !categories.any(
                          (c) => c['name']!.toLowerCase() == name.toLowerCase(),
                        )) {
                      categories.add({
                        'name': name,
                        'image': image.isNotEmpty
                            ? image
                            : 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
                      });
                    }
                  }
                }

                return SliverPadding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 24 : 16,
                    vertical: 8,
                  ),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 220,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                      childAspectRatio: 0.85,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final cat = categories[index];
                        return _CategoryGridCard(
                          name: cat['name']!,
                          imageUrl: cat['image']!,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CategoryProductsScreen(
                                  categoryName: cat['name']!,
                                  wishlistIds: wishlistIds ?? {},
                                  onToggleWishlist:
                                      onToggleWishlist ?? (_, __) {},
                                ),
                              ),
                            );
                          },
                        );
                      },
                      childCount: categories.length,
                    ),
                  ),
                );
              },
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }
}

class _CategoryGridCard extends StatefulWidget {
  final String name;
  final String imageUrl;
  final VoidCallback onTap;

  const _CategoryGridCard({
    required this.name,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  State<_CategoryGridCard> createState() => _CategoryGridCardState();
}

class _CategoryGridCardState extends State<_CategoryGridCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          transform: Matrix4.translationValues(0, _isHovered ? -4 : 0, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.grey.shade100,
                    boxShadow: [
                      BoxShadow(
                        color:
                            Colors.black.withOpacity(_isHovered ? 0.12 : 0.05),
                        blurRadius: _isHovered ? 12 : 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.network(
                      widget.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Center(
                        child: Icon(
                          Icons.category_outlined,
                          size: 36,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
