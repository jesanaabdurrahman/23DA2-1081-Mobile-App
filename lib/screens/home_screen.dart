import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildSearchSection(),
                const SizedBox(height: 32),
                _buildHeroBanner(),
                const SizedBox(height: 40),
                _buildCategorySection(),
                const SizedBox(height: 40),
                _buildFeaturedSection(context),
                const SizedBox(height: 40),
                _buildExploreMoreHeader(),
                const SizedBox(height: 16),
              ]),
            ),
          ),
          _buildExploreGrid(),
          const SliverPadding(padding: EdgeInsets.only(bottom: 120)),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      pinned: false,
      elevation: 0,
      backgroundColor: AppTheme.surface.withValues(alpha: 0.8),
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      leading: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.menu, color: Colors.black45),
      ),
      title: Text(
        'GOLDEN HAZE',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          fontSize: 18,
          letterSpacing: 4,
          fontWeight: FontWeight.w900,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search, color: Colors.black45),
        ),
      ],
    );
  }

  Widget _buildSearchSection() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search the collection...',
          hintStyle: TextStyle(color: AppTheme.outlineVariant, fontSize: 14),
          prefixIcon: Icon(Icons.search, color: AppTheme.outlineVariant),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 240,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          image: const DecorationImage(
            image: AssetImage('images/hero_banner.jpg'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySection() {
    final categories = [
      {'name': 'DREASES', 'icon': Icons.checkroom},
      {'name': 'TOPS', 'icon': Icons.checkroom},
      {'name': 'OUTERWEAR', 'icon': Icons.style},
      {'name': 'ACCESSORIES', 'icon': Icons.diamond},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Shop by Category',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories.map((cat) => _buildCategoryItem(cat)).toList(),
        ),
      ],
    );
  }

  Widget _buildCategoryItem(Map<String, dynamic> cat) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: const BoxDecoration(
            color: AppTheme.secondaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(cat['icon'] as IconData, color: AppTheme.primary, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          cat['name'] as String,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: AppTheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Featured Products',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              _buildFeaturedCard(
                context,
                title: 'Merino Wool\nTrench Coat',
                subtitle: 'LIMITED EDITION',
                image: 'images/dress1.jpg',
                isLocal: true,
              ),
              const SizedBox(width: 16),
              _buildFeaturedCard(
                context,
                title: 'Flowing Silk\nMidi Dress',
                subtitle: 'NEW ARRIVAL',
                image: 'images/dress2.jpg',
                isLocal: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedCard(BuildContext context, {required String title, required String subtitle, required String image, bool isLocal = false}) {
    return GestureDetector(
      onTap: () => context.push('/product-details'),
      child: Container(
        width: 280,
        height: 350,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          image: DecorationImage(
            image: isLocal ? AssetImage(image) as ImageProvider : NetworkImage(image),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
                ),
              ),
            ),
            Positioned(
              bottom: 24,
              left: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.favorite_border, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExploreMoreHeader() {
    return const Text(
      'Explore More',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildExploreGrid() {
    final products = [
      {'name': 'Pure Cashmere Knit', 'price': 'Rs.155.00', 'image': 'images/dress3.jpg', 'isLocal': 'true'},
      {'name': 'Hand-Stitched Bag', 'price': 'Rs.310.00', 'image': 'images/bag1.jpg', 'isLocal': 'true'},
      {'name': 'Evening Silk Gown', 'price': 'Rs.420.00', 'image': 'images/dress4.jpg', 'isLocal': 'true'},
      {'name': 'Tailored Blazer', 'price': 'Rs.285.00', 'image': 'images/dress5.jpg', 'isLocal': 'true'},
    ];

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 24,
          crossAxisSpacing: 16,
          childAspectRatio: 0.65,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final product = products[index % products.length];
            return _buildProductCard(context, product);
          },
          childCount: 8,
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Map<String, String> product) {
    return GestureDetector(
      onTap: () => context.push('/product-details'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: DecorationImage(
                  image: product['isLocal'] == 'true' ? AssetImage(product['image']!) as ImageProvider : NetworkImage(product['image']!),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.favorite_border, color: Colors.black, size: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            product['name']!,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppTheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            product['price']!,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
