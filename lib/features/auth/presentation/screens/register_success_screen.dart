import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/images.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class RegisterSuccessScreen extends StatelessWidget {
  const RegisterSuccessScreen({super.key});

  static const String routeName = '/register-success';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: AppCachedImage(
              imageUrl: AppImage.kAuthSuccessBackground,
              fit: BoxFit.cover,
            ),
          ),
          // Main content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 32),
                // Avatars row
                SizedBox(
                  height: 120,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Positioned(
                        left: 32,
                        top: 40,
                        child: _buildAvatar(
                          'https://randomuser.me/api/portraits/men/32.jpg',
                        ),
                      ),
                      Positioned(
                        right: 32,
                        top: 40,
                        child: _buildAvatar(
                          'https://randomuser.me/api/portraits/men/33.jpg',
                        ),
                      ),
                      Positioned(
                        left: 0,
                        top: 80,
                        child: _buildAvatar(
                          'https://randomuser.me/api/portraits/women/44.jpg',
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 80,
                        child: _buildAvatar(
                          'https://randomuser.me/api/portraits/men/45.jpg',
                        ),
                      ),
                      Positioned(
                        top: 0,
                        child: _buildAvatar(
                          'https://randomuser.me/api/portraits/men/46.jpg',
                          size: 64,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Glassmorphic card with confetti and message
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextRegular(
                                  'John Watson',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.verified,
                                  color: Colors.blue,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                TextRegular(
                                  'Counsellor',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: Colors.blue,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            TextRegular(
                              'Addiction doesn\'t define you. Your past mistakes don\'t define you. Community is here.',
                              fontSize: 12,
                              color: Colors.black87,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 0,
                        child: Image.asset(
                          AppImage.kConfetti,
                          width: 40,
                          height: 40,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                // Welcome text
                TextHeader(
                  'Welcome to LSM',
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: TextRegular(
                    "Thank you for signing up! You\'ve just taken the first step toward a supportive and uplifting community",
                    color: Colors.black54,
                    fontSize: 14,
                    textAlign: TextAlign.center,
                  ),
                ),
                const Spacer(),
                // Sign in button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: CustomButton(
                    title: 'Sign in',
                    onTap: () {
                      context.push(LoginScreen.routeName);
                    },
                  ),
                ),
                const SizedBox(height: 24),
                // Privacy policy and terms
                const PrivacyTermsWidget(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildAvatar(String url, {double size = 56}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: ClipOval(
        child: AppCachedImage(
          imageUrl: url,
          width: size,
          height: size,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
