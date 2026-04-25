import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildEditorialHeader(),
                const SizedBox(height: 48),
                _buildCategoryChips(),
                const SizedBox(height: 24),
                _buildFilters(context),
                const SizedBox(height: 48),
              ]),
            ),
          ),
          _buildAsymmetricGrid(),
          const SliverPadding(padding: EdgeInsets.only(bottom: 120)),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      elevation: 0,
      backgroundColor: AppTheme.surface.withValues(alpha: 0.8),
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      leading: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.menu, color: AppTheme.primaryContainer),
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
          icon: const Icon(Icons.search, color: AppTheme.primaryContainer),
        ),
      ],
    );
  }

  Widget _buildEditorialHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'New Collection',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.w800,
            letterSpacing: -2,
            height: 0.9,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Elevated essentials crafted with architectural precision and ethereal silhouettes.',
          style: TextStyle(
            fontSize: 18,
            color: AppTheme.onSurfaceVariant.withValues(alpha: 0.8),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChips() {
    final categories = ['All Items', 'Dresses', 'Blazers', 'Tops', 'Accessories'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: categories.map((cat) {
          final isFirst = cat == 'All Items';
          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: Chip(
              label: Text(
                cat,
                style: TextStyle(
                  color: isFirst ? AppTheme.onPrimaryContainer : AppTheme.onSurfaceVariant,
                  fontWeight: isFirst ? FontWeight.bold : FontWeight.w500,
                ),
              ),
              backgroundColor: isFirst ? AppTheme.primaryContainer : AppTheme.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide.none,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFilters(BuildContext context) {
    return Column(
      children: [
        Container(height: 1, color: AppTheme.outlineVariant.withValues(alpha: 0.1)),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                _buildFilterButton('Size'),
                const SizedBox(width: 12),
                _buildFilterButton('Price Range'),
              ],
            ),
            const Row(
              children: [
                Icon(Icons.sort, size: 18, color: AppTheme.onSurfaceVariant),
                SizedBox(width: 4),
                Text(
                  'Sort by: Featured',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterButton(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.outlineVariant.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(width: 4),
          const Icon(Icons.expand_more, size: 16),
        ],
      ),
    );
  }

  Widget _buildAsymmetricGrid() {
    final products = [
      {
        'name': 'Silk Satin Slip Dress',
        'color': 'Moonlight White',
        'price': 'Rs.320',
        'image': 'images/dress6.jpg',
        'isLocal': true,
        'stagger': false,
      },
      {
        'name': 'Sculpted Wool Blazer',
        'color': 'Midnight Shadow',
        'price': 'Rs.540',
        'image': 'images/dress1.jpg',
        'isLocal': true,
        'stagger': true,
      },
      {
        'name': 'Draped Organza Top',
        'color': 'Cloud Pink',
        'price': 'Rs.180',
        'image': 'images/dress2.jpg',
        'isLocal': true,
        'stagger': false,
      },
    ];

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 48,
          childAspectRatio: 0.8,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final product = products[index % products.length];
            return Transform.translate(
              offset: Offset(0, product['stagger'] == true && MediaQuery.of(context).size.width > 600 ? 50 : 0),
              child: _buildProductCard(context, product),
            );
          },
          childCount: 6,
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Map<String, dynamic> product) {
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
                  image: product['isLocal'] == true ? AssetImage(product['image'] as String) as ImageProvider : NetworkImage(product['image'] as String),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.favorite_border, color: AppTheme.onSurface),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'] as String,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    product['color'] as String,
                    style: const TextStyle(fontSize: 13, color: AppTheme.onSurfaceVariant, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Text(
                product['price'] as String,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
