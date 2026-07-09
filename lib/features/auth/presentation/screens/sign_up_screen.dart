import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:bitewise_ai/features/dashboard/presentation/screens/dashboard_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bitewise_ai/core/theme/theme_provider.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic>? generatedPlan;
  const SignUpScreen({super.key, this.generatedPlan});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;
  bool _showContinueButton = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() {
      setState(() {
        _showContinueButton = _emailController.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleSignUp(String provider) {
    setState(() => _isLoading = true);
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() => _isLoading = false);
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => DashboardScreen(generatedPlan: widget.generatedPlan ?? {}),
          ),
          (route) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF09090B) : const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          // --- BACKGROUND FLOATING ELEMENTS ---
          const _BackgroundElements(),

          // --- CONTENT ---
          SafeArea(
            child: Stack(
              children: [
                Positioned(
                  top: 10,
                  right: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        isDark ? LucideIcons.sun : LucideIcons.moon,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                      onPressed: () {
                        ref.read(themeProvider.notifier).toggleTheme();
                      },
                    ),
                  ),
                ),
                Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo/Header
                        _buildHeader(isDark),
                        const Gap(48),

                        // Buttons Container (Glassmorphism)
                        _buildSignUpCard(isDark),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: isDark ? Colors.white : Colors.black,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 40,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Transform.rotate(
            angle: 6 * pi / 180,
            child: Icon(
              LucideIcons.flame,
              size: 48,
              color: isDark ? Colors.black : Colors.white,
            ),
          ),
        ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
        const Gap(24),
        Text(
          'BiteWise AI',
          style: GoogleFonts.inter(
            fontSize: 48,
            fontWeight: FontWeight.w900,
            letterSpacing: -2,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        const Gap(8),
        Text(
          'Create your account',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildSignUpCard(bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDark 
              ? Colors.black.withValues(alpha: 0.4) 
              : Colors.white.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: isDark ? Colors.white.withValues(alpha: 0.2) : Colors.black.withValues(alpha: 0.1),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Apple Button
              _SocialButton(
                onPressed: () => _handleSignUp('Apple'),
                isLoading: _isLoading,
                icon: SvgPicture.string(
                  '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M17.05 20.28c-.98.95-2.05.88-3.08.35-1.09-.56-2.09-.48-3.08.35-1.04.86-2.17.94-3.15.06C5.07 18.66 3.5 14.85 5.56 11.23c1.03-1.8 2.64-2.78 4.51-2.74 1.15.03 2.19.64 3.06.64.84 0 2.22-.84 3.66-.66 1.55.19 2.92.95 3.86 2.33-3.23 1.83-2.67 6.11.89 7.69-.64 1.25-1.41 2.39-2.28 3.57-.42.58-1.27 1.29-2.21 1.22zm-3.26-17.6c.94-.12 2.07.6 2.75 1.48.74.96.69 2.58-.26 3.73-.87 1.05-2.29.56-2.92-.29-.68-.91-1.25-2.43.43-4.92z"/></svg>',
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    isDark ? Colors.black : Colors.white, 
                    BlendMode.srcIn
                  ),
                ),
                label: 'Sign up with Apple',
                backgroundColor: isDark ? Colors.white : Colors.black,
                textColor: isDark ? Colors.black : Colors.white,
              ),
              const Gap(16),
              
              // Google Button
              _SocialButton(
                onPressed: () => _handleSignUp('Google'),
                isLoading: false,
                icon: SvgPicture.string(
                  '<svg viewBox="0 0 24 24"><path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4"/><path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853"/><path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z" fill="#FBBC05"/><path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" fill="#EA4335"/></svg>',
                  width: 22,
                  height: 22,
                ),
                label: 'Sign up with Google',
                backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
                textColor: isDark ? Colors.white : const Color(0xFF111827),
                hasBorder: !isDark,
              ),
              const Gap(16),

              // Divider
              Row(
                children: [
                  Expanded(child: Divider(color: isDark ? Colors.grey[800] : Colors.grey[200])),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'or',
                      style: GoogleFonts.inter(
                        color: Colors.grey[500],
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: isDark ? Colors.grey[800] : Colors.grey[200])),
                ],
              ),
              const Gap(16),

              // Email Form
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: GoogleFonts.inter(color: isDark ? Colors.white : Colors.black),
                decoration: InputDecoration(
                  hintText: 'Enter email address',
                  hintStyle: GoogleFonts.inter(color: Colors.grey[400]),
                  filled: true,
                  fillColor: isDark ? Colors.black.withValues(alpha: 0.3) : Colors.grey[50],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: isDark ? Colors.grey[800]! : Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: isDark ? Colors.grey[800]! : Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: isDark ? Colors.white : Colors.black),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                ),
              ),
              
              if (_showContinueButton) ...[
                const Gap(12),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => _handleSignUp('email'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? const Color(0xFF374151) : const Color(0xFF111827),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Continue',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Gap(8),
                        const Icon(LucideIcons.arrowRight, size: 18, color: Colors.white),
                      ],
                    ),
                  ).animate().fadeIn().slideY(begin: 0.1, end: 0),
                ),
              ],

              const Gap(16),
              TextButton(
                onPressed: () => Navigator.of(context).pushReplacementNamed('/signin'),
                child: Text(
                  'Already have an account? Sign In',
                  style: GoogleFonts.inter(
                    color: Colors.grey[500],
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;
  final Widget icon;
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final bool hasBorder;

  const _SocialButton({
    required this.onPressed,
    required this.isLoading,
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.hasBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 4,
          shadowColor: Colors.black.withValues(alpha: 0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: hasBorder ? BorderSide(color: Colors.grey[200]!) : BorderSide.none,
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  icon,
                  const Gap(12),
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _BackgroundElements extends StatelessWidget {
  const _BackgroundElements();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Stack(
      children: [
        // Large blurred blobs
        Positioned(
          top: -100,
          left: -100,
          child: _BlurBlob(
            color: isDark 
                ? const Color(0xFF064E3B).withValues(alpha: 0.3) 
                : const Color(0xFFBBF7D0).withValues(alpha: 0.5),
            size: 400,
          ),
        ),
        Positioned(
          bottom: -100,
          right: -100,
          child: _BlurBlob(
            color: isDark 
                ? const Color(0xFF1E3A8A).withValues(alpha: 0.3) 
                : const Color(0xFFDBEAFE).withValues(alpha: 0.5),
            size: 350,
          ),
        ),

        // 3D Emojis
        const _FloatingEmoji(emoji: '🥑', size: 80, left: 0.1, top: 0.15, duration: 6),
        const _FloatingEmoji(emoji: '🍳', size: 60, left: 0.8, top: 0.1, duration: 7, delay: 1),
        const _FloatingEmoji(emoji: '🫐', size: 40, left: 0.6, top: 0.25, duration: 5, delay: 2),
        const _FloatingEmoji(emoji: '🥗', size: 90, left: 0.05, top: 0.55, duration: 8, delay: 0.5),
        const _FloatingEmoji(emoji: '🥩', size: 70, left: 0.85, top: 0.6, duration: 6.5, delay: 1.5),
        const _FloatingEmoji(emoji: '🍎', size: 50, left: 0.4, top: 0.85, duration: 6),
        const _FloatingEmoji(emoji: '🥥', size: 60, left: 0.7, top: 0.4, duration: 7.5, delay: 3),
        const _FloatingEmoji(emoji: '🥪', size: 55, left: 0.2, top: 0.4, duration: 6.8, delay: 2.5),
      ],
    );
  }
}

class _BlurBlob extends StatelessWidget {
  final Color color;
  final double size;

  const _BlurBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    ).animate().blur(begin: const Offset(40, 40), end: const Offset(80, 80));
  }
}

class _FloatingEmoji extends StatelessWidget {
  final String emoji;
  final double size;
  final double left;
  final double top;
  final double duration;
  final double delay;

  const _FloatingEmoji({
    required this.emoji,
    required this.size,
    required this.left,
    required this.top,
    required this.duration,
    this.delay = 0,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Positioned(
      left: left * screenWidth,
      top: top * screenHeight,
      child: Opacity(
        opacity: 0.6,
        child: Text(
          emoji,
          style: TextStyle(
            fontSize: size,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 15,
                offset: const Offset(0, 10),
              ),
            ],
          ),
        ),
      )
      .animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(
        begin: 0,
        end: -20,
        duration: duration.seconds,
        curve: Curves.easeInOut,
        delay: delay.seconds,
      )
      .rotate(
        begin: 0,
        end: 0.05,
        duration: duration.seconds,
        curve: Curves.easeInOut,
        delay: delay.seconds,
      ),
    );
  }
}
