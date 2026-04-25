import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme.dart';

class ShippingAddressSetupScreen extends StatelessWidget {
  const ShippingAddressSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStepHeader(),
                  const SizedBox(height: 16),
                  RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 48, height: 1),
                      children: const [
                        TextSpan(text: 'Shipping\n'),
                        TextSpan(
                          text: 'Information',
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w300,
                            color: AppTheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Define where your curated selections will arrive. We ensure every package is handled with the utmost care.',
                    style: TextStyle(color: AppTheme.onSurfaceVariant, fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 48),
                  _buildMainAddressCard(),
                  const SizedBox(height: 24),
                  _buildLocationDetailsGrid(),
                  const SizedBox(height: 24),
                  _buildCountrySelector(),
                  const SizedBox(height: 48),
                  _buildActionButton(context),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      backgroundColor: AppTheme.surface.withValues(alpha: 0.7),
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppTheme.primary),
        onPressed: () => context.pop(),
      ),
      title: const Text(
        'ACCOUNT SETUP',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 2),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: AppTheme.primary),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildStepHeader() {
    return const Row(
      children: [
        Text(
          'STEP 02',
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2, color: AppTheme.primary),
        ),
        SizedBox(width: 8),
        Expanded(child: Divider(color: AppTheme.outlineVariant)),
      ],
    );
  }

  Widget _buildMainAddressCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.outlineVariant.withValues(alpha: 0.15)),
      ),
      child: Column(
        children: [
          _buildInputField(label: 'ADDRESS LINE 1', hint: '123 Ethereal Lane'),
          const SizedBox(height: 24),
          _buildInputField(label: 'ADDRESS LINE 2 (OPTIONAL)', hint: 'Suite 405, Floor 2'),
        ],
      ),
    );
  }

  Widget _buildLocationDetailsGrid() {
    return Row(
      children: [
        Expanded(child: _buildLocationField(label: 'CITY', hint: 'New York')),
        const SizedBox(width: 16),
        Expanded(child: _buildLocationField(label: 'STATE', hint: 'NY')),
        const SizedBox(width: 16),
        Expanded(child: _buildLocationField(label: 'ZIP CODE', hint: '10001')),
      ],
    );
  }

  Widget _buildLocationField({required String label, required String hint}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.outlineVariant.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1, color: AppTheme.onSurfaceVariant),
          ),
          TextField(
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(fontSize: 13, color: AppTheme.outlineVariant),
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.only(top: 8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Text(
            label,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2, color: AppTheme.onSurfaceVariant),
          ),
        ),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppTheme.outlineVariant),
            filled: true,
            fillColor: AppTheme.surfaceContainerLow,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(32),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildCountrySelector() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.outlineVariant.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Country / Region', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Text('Select your shipping destination', style: TextStyle(color: AppTheme.onSurfaceVariant, fontSize: 12)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(32),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: 'United States',
                isExpanded: true,
                items: ['United States', 'United Kingdom', 'France', 'Japan', 'Italy']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (_) {},
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.signatureGradient,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primary.withValues(alpha: 0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () => context.go('/'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
          ),
          child: const Text(
            'CONTINUE TO PAYMENT',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.5),
          ),
        ),
      ),
    );
  }
}
