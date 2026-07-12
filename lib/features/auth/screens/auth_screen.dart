// ignore_for_file: use_super_parameters, deprecated_member_use

import 'package:shopwave/common/widgets/custom_button.dart';
import 'package:shopwave/common/widgets/custom_textfield.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:flutter/material.dart';
import 'package:shopwave/features/auth/services/auth_service.dart';

enum Auth {
  signin,
  signup,
}

class AuthScreen extends StatefulWidget {
  static const String routeName = '/auth-screen';

  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  Auth _auth = Auth.signup;
  bool _obscurePassword = true;
  final _signUpFormKey = GlobalKey<FormState>();
  final _signInFormKey = GlobalKey<FormState>();
  final AuthService authService = AuthService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void signUpUser() {
    authService.signUpUser(
      context: context,
      email: _emailController.text,
      password: _passwordController.text,
      name: _nameController.text,
    );
  }

  void signInUser() {
    authService.signInUser(
      context: context,
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  void _showSocialComingSoon(String provider) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$provider sign-in is coming soon')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final bool isSignup = _auth == Auth.signup;

    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _AuthHeader(),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  GlobalVariables.spaceM,
                  GlobalVariables.spaceL,
                  GlobalVariables.spaceM,
                  GlobalVariables.spaceL,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildAuthCard(isSignup),
                    const SizedBox(height: GlobalVariables.spaceL),
                    const _FeatureBadges(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAuthCard(bool isSignup) {
    return Container(
      padding: const EdgeInsets.all(GlobalVariables.spaceM),
      decoration: BoxDecoration(
        color: GlobalVariables.surfaceColor,
        borderRadius: BorderRadius.circular(GlobalVariables.radiusL),
        boxShadow: GlobalVariables.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSegmentedToggle(),
          const SizedBox(height: GlobalVariables.spaceL),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: isSignup ? _buildSignUpForm() : _buildSignInForm(),
          ),
          const SizedBox(height: GlobalVariables.spaceL),
          _buildDividerWithLabel(),
          const SizedBox(height: GlobalVariables.spaceM),
          _buildSocialButtons(),
        ],
      ),
    );
  }

  Widget _buildSegmentedToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: GlobalVariables.fieldFillColor,
        borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
      ),
      child: Row(
        children: [
          _segmentButton('Sign Up', Auth.signup),
          _segmentButton('Sign In', Auth.signin),
        ],
      ),
    );
  }

  Widget _segmentButton(String label, Auth value) {
    final bool selected = _auth == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _auth = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? GlobalVariables.secondaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(GlobalVariables.radiusS - 2),
            boxShadow: selected ? GlobalVariables.subtleShadow : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: selected ? Colors.white : GlobalVariables.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignUpForm() {
    return Form(
      key: _signUpFormKey,
      child: Column(
        key: const ValueKey('signup'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomTextField(
            controller: _nameController,
            hintText: 'Full Name',
            prefixIcon: Icons.person_outline,
          ),
          const SizedBox(height: GlobalVariables.spaceM),
          CustomTextField(
            controller: _emailController,
            hintText: 'Email Address',
            prefixIcon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: GlobalVariables.spaceM),
          _buildPasswordField(),
          const SizedBox(height: GlobalVariables.spaceL),
          CustomButton(
            text: 'Create Account',
            onTap: () {
              if (_signUpFormKey.currentState!.validate()) {
                signUpUser();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSignInForm() {
    return Form(
      key: _signInFormKey,
      child: Column(
        key: const ValueKey('signin'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomTextField(
            controller: _emailController,
            hintText: 'Email Address',
            prefixIcon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: GlobalVariables.spaceM),
          _buildPasswordField(),
          const SizedBox(height: GlobalVariables.spaceL),
          CustomButton(
            text: 'Sign In',
            onTap: () {
              if (_signInFormKey.currentState!.validate()) {
                signInUser();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField() {
    return CustomTextField(
      controller: _passwordController,
      hintText: 'Password',
      prefixIcon: Icons.lock_outline,
      obscureText: _obscurePassword,
      suffixIcon: IconButton(
        icon: Icon(
          _obscurePassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
        ),
        onPressed: () =>
            setState(() => _obscurePassword = !_obscurePassword),
      ),
    );
  }

  Widget _buildDividerWithLabel() {
    return const Row(
      children: [
        Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: GlobalVariables.spaceM),
          child: Text(
            'OR',
            style: TextStyle(
              color: GlobalVariables.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
        Expanded(child: Divider()),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _showSocialComingSoon('Google'),
            icon: const Icon(Icons.g_mobiledata, size: 28, color: Color(0xFFDB4437)),
            label: const Text('Google'),
          ),
        ),
        const SizedBox(width: GlobalVariables.spaceM),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _showSocialComingSoon('Apple'),
            icon: const Icon(Icons.apple, size: 22, color: Colors.black),
            label: const Text('Apple'),
          ),
        ),
      ],
    );
  }
}

/// Rounded gradient hero at the top of the auth screen.
class _AuthHeader extends StatelessWidget {
  const _AuthHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        GlobalVariables.spaceL,
        GlobalVariables.spaceXL + 12,
        GlobalVariables.spaceL,
        GlobalVariables.spaceXL,
      ),
      decoration: const BoxDecoration(
        gradient: GlobalVariables.brandGradient,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(GlobalVariables.radiusL + 8),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
              ),
              child: const Icon(
                Icons.shopping_bag_rounded,
                color: Colors.white,
                size: 34,
              ),
            ),
            const SizedBox(height: GlobalVariables.spaceM),
            const Text(
              'Welcome to',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'ShopWave',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: GlobalVariables.spaceS),
            Text(
              'Discover amazing products\nat unbeatable prices.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.92),
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Trust badges shown below the auth card.
class _FeatureBadges extends StatelessWidget {
  const _FeatureBadges();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _FeatureBadge(icon: Icons.verified_user_outlined, label: 'Secure'),
        _FeatureBadge(icon: Icons.local_shipping_outlined, label: 'Fast'),
        _FeatureBadge(icon: Icons.local_offer_outlined, label: 'Deals'),
      ],
    );
  }
}

class _FeatureBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: GlobalVariables.secondaryColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
          ),
          child: Icon(icon, color: GlobalVariables.secondaryColor, size: 24),
        ),
        const SizedBox(height: GlobalVariables.spaceS),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: GlobalVariables.textPrimary,
          ),
        ),
      ],
    );
  }
}