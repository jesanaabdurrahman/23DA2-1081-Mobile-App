import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String selectedSize = 'M';
  Color selectedColor = const Color(0xFFF3E5F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceContainerLowest,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildHeroImage(context),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildContentHeader(),
                    const SizedBox(height: 32),
                    _buildColorSelector(),
                    const SizedBox(height: 32),
                    _buildSizeSelector(),
                    const SizedBox(height: 32),
                    _buildDescription(),
                    
                    const SizedBox(height: 120),
                  ]),
                ),
              ),
            ],
          ),
          _buildBottomActionDock(context),
        ],
      ),
    );
  }

  Widget _buildHeroImage(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 500,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
            onPressed: () => context.pop(),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.favorite_border, color: Colors.black, size: 20),
              onPressed: () {},
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'images/dress1.jpg',
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withValues(alpha: 0.3), Colors.transparent],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Merino Wool Trench',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, height: 1.1),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'LIMITED EDITION COLLECTION',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2, color: AppTheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Rs.450', style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.onPrimaryContainer)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.star, color: Color(0xFFFFD700), size: 16),
            const SizedBox(width: 4),
            const Text('4.9', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 4),
            Text('(120 Reviews)', style: TextStyle(color: AppTheme.onSurfaceVariant.withValues(alpha: 0.6), fontSize: 13)),
          ],
        ),
      ],
    );
  }

  Widget _buildColorSelector() {
    final colors = [
      const Color(0xFFF3E5F5), // Lavender
      const Color(0xFFEFEBE9), // Stone
      const Color(0xFF263238), // Charcoal
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('COLOR', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
        const SizedBox(height: 16),
        Row(
          children: colors.map((c) {
            final isSelected = selectedColor == c;
            return GestureDetector(
              onTap: () => setState(() => selectedColor = c),
              child: Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: isSelected ? AppTheme.primary : Colors.transparent, width: 2),
                ),
                child: CircleAvatar(radius: 20, backgroundColor: c),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSizeSelector() {
    final sizes = ['XS', 'S', 'M', 'L', 'XL'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('SIZE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
            TextButton(
              onPressed: () {},
              child: const Text('SIZE GUIDE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.primary)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: sizes.map((size) {
            final isSelected = selectedSize == size;
            return GestureDetector(
              onTap: () => setState(() => selectedSize = size),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.onBackground : AppTheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  size,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.onBackground,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('DESCRIPTION', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2)),
        const SizedBox(height: 12),
        Text(
          'A contemporary reimagining of the classic trench coast. Crafted from 100% sustainably sourced Merino wool, this piece features a fluid silhouette that transitions effortlessly from day to evening.',
          style: TextStyle(fontSize: 15, color: AppTheme.onSurfaceVariant.withValues(alpha: 0.8), height: 1.6),
        ),
      ],
    );
  }

  Widget _buildInfoAccordions() {
    return Column(
      children: [
        _buildAccordionItem('MATERIALS & CARE'),
        _buildAccordionItem('SHIPPING & RETURNS'),
      ],
    );
  }

  Widget _buildAccordionItem(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppTheme.outlineVariant.withValues(alpha: 0.1))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          const Icon(Icons.add, size: 20),
        ],
      ),
    );
  }

  Widget _buildBottomActionDock(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 110,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          border: Border(top: BorderSide(color: AppTheme.outlineVariant.withValues(alpha: 0.1))),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.share_outlined, color: AppTheme.onBackground),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: GestureDetector(
                onTap: () => context.go('/cart'),
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: AppTheme.signatureGradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'ADD TO CART',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
