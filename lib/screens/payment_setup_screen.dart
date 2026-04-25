import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme.dart';

class PaymentSetupScreen extends StatelessWidget {
  const PaymentSetupScreen({super.key});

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
                  _buildHeader(),
                  const SizedBox(height: 32),
                  _buildVisualCard(),
                  const SizedBox(height: 40),
                  _buildPaymentMethodSelector(),
                  const SizedBox(height: 40),
                  _buildForm(),
                  const SizedBox(height: 32),
                  _buildConciergeCard(),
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

  Widget _buildHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Secure Checkout',
          style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800, letterSpacing: -1, height: 1.1),
        ),
        SizedBox(height: 8),
        Text(
          'Elevate your experience with our sophisticated and encrypted payment gateway.',
          style: TextStyle(color: AppTheme.onSurfaceVariant, fontSize: 16, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildVisualCard() {
    return Container(
      height: 220,
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: AppTheme.signatureGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.3),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PREMIUM MEMBER',
                    style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 48,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ],
              ),
              const Icon(Icons.payments, color: Colors.white, size: 40),
            ],
          ),
          const Text(
            '•••• •••• •••• 4242',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 4),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCardLabel('CARDHOLDER', 'ISABELLA V. MERCER'),
              _buildCardLabel('EXPIRY', '12 / 26'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardLabel(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildPaymentMethodSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildMethodChip('Credit Card', Icons.credit_card, isSelected: true),
          const SizedBox(width: 12),
          _buildMethodChip('Apple Pay', Icons.apple, isSelected: false),
          const SizedBox(width: 12),
          _buildMethodChip('Bank Transfer', Icons.account_balance, isSelected: false),
        ],
      ),
    );
  }

  Widget _buildMethodChip(String label, IconData icon, {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryContainer : AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(30),
        boxShadow: isSelected ? [BoxShadow(color: AppTheme.primary.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4))] : [],
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: isSelected ? AppTheme.onPrimaryContainer : AppTheme.onSurface),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isSelected ? AppTheme.onPrimaryContainer : AppTheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Column(
      children: [
        _buildTextField(label: 'CARDHOLDER NAME', hint: 'Isabella V. Mercer'),
        const SizedBox(height: 24),
        _buildTextField(label: 'CARD NUMBER', hint: '0000 0000 0000 0000', suffixIcon: Icons.lock_outline),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(child: _buildTextField(label: 'EXPIRY DATE', hint: 'MM / YY')),
            const SizedBox(width: 16),
            Expanded(child: _buildTextField(label: 'CVV', hint: '•••')),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField({required String label, required String hint, IconData? suffixIcon}) {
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
            fillColor: AppTheme.surfaceContainerLowest,
            suffixIcon: suffixIcon != null ? Icon(suffixIcon, color: AppTheme.primary.withValues(alpha: 0.4), size: 18) : null,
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

  Widget _buildConciergeCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: const Icon(Icons.diamond_outlined, color: AppTheme.primary, size: 24),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Concierge Credit', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('Use your editorial house credit', style: TextStyle(color: AppTheme.onSurfaceVariant, fontSize: 12)),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('APPLY', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return Column(
      children: [
        SizedBox(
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
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'CONFIRM & AUTHORIZE',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.verified_user, size: 14, color: AppTheme.onSurfaceVariant),
            SizedBox(width: 4),
            Text(
              'ENCRYPTED BY BOUTIQUE SECURE 256-BIT SSL',
              style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1, color: AppTheme.onSurfaceVariant),
            ),
          ],
        ),
      ],
    );
  }
}
