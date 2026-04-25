import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme.dart';

class PersonalInfoSetupScreen extends StatelessWidget {
  const PersonalInfoSetupScreen({super.key});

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
                  _buildHeroImage(),
                  const SizedBox(height: 32),
                  const Text(
                    'Step 1 of 4',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(height: 1.1),
                      children: const [
                        TextSpan(text: 'Create your profile '),
                        TextSpan(
                          text: 'signature',
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w300,
                            color: AppTheme.primary,
                          ),
                        ),
                        TextSpan(text: '.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),
                  _buildTextField(label: 'FULL NAME', hint: 'Julianne Moore', icon: Icons.person_outline),
                  const SizedBox(height: 24),
                  _buildTextField(label: 'EMAIL ADDRESS', hint: 'julianne@editorial.com', icon: Icons.alternate_email),
                  const SizedBox(height: 24),
                  _buildTextField(label: 'PHONE NUMBER', hint: '+1 (555) 000-0000', icon: Icons.call_outlined),
                  const SizedBox(height: 24),
                  _buildTextField(label: 'DATE OF BIRTH', hint: 'DD / MM / YYYY', icon: Icons.calendar_today_outlined),
                  const SizedBox(height: 48),
                  _buildInfoCard(),
                  const SizedBox(height: 48),
                  _buildActionButtons(context),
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

  Widget _buildHeroImage() {
    return Container(
      height: 280,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: AssetImage('images/profile.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, required String hint, required IconData icon}) {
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
            prefixIcon: Icon(icon, color: AppTheme.primary.withValues(alpha: 0.2)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.all(20),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.secondaryContainer.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Privacy & Elegance',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 8),
          Text(
            'Your details are curated with the same care as our collections. We only use this information to personalize your boutique experience.',
            style: TextStyle(color: AppTheme.onSurfaceVariant, fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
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
                    'CONTINUE TO PREFERENCES',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () => context.pop(),
          child: const Text(
            'Skip for now',
            style: TextStyle(color: AppTheme.onSurfaceVariant, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
