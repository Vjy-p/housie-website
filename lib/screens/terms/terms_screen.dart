import 'package:flutter/foundation.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:housie_tambola/utils/responsive.dart';
import 'package:housie_tambola/utils/theme/app_colors.dart';
import 'package:housie_tambola/widgets/background/custom_background.dart';
import 'package:housie_tambola/widgets/bullet_widget.dart';
import 'package:housie_tambola/widgets/card_widget.dart';
import 'package:housie_tambola/widgets/glass_container.dart';
import 'package:material_ui/material_ui.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return CustomBackground(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 24,
          vertical: isMobile ? 20 : 60,
        ),
        physics: const BouncingScrollPhysics(),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(
                  isMobile: isMobile,
                  onTap: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/');
                    }
                  },
                ),
                if (!kIsWeb && isMobile)
                  const SizedBox(height: 30)
                else
                  const SizedBox(height: 50),
                const CardWidget(
                  index: 0,
                  icon: Icons.description_outlined,
                  title: 'Welcome',
                  description:
                      'Welcome to Housie – Tambola. By downloading, installing, or using the application, you agree to these Terms & Conditions. If you do not agree, do not use the application.',
                ),
                const CardWidget(
                  index: 1,
                  icon: Icons.apps,
                  title: 'Entertainment Only',
                  description:
                      'Housie – Tambola is a game intended for entertainment purposes only. It does not offer real-money gambling, betting, or cash prizes. Use the application in accordance with applicable laws.',
                ),
                const CardWidget(
                  index: 2,
                  icon: Icons.login,
                  title: 'Google Sign-In and Your Account',
                  child: Column(
                    children: [
                      Bullet(
                        0,
                        'Google Sign-In is used to authenticate users and provide access to app features.',
                      ),
                      Bullet(
                        1,
                        'You are responsible for using an account that you are authorized to access and for keeping your Google account secure.',
                      ),
                      Bullet(
                        2,
                        'Do not impersonate another person or provide misleading account or profile information.',
                      ),
                      Bullet(
                        3,
                        "Your use of Google Sign-In is also subject to Google's applicable terms and policies.",
                      ),
                    ],
                  ),
                ),
                const CardWidget(
                  index: 3,
                  icon: Icons.rule,
                  title: 'User Responsibilities',
                  child: Column(
                    children: [
                      Bullet(
                        0,
                        'Do not cheat, exploit bugs, manipulate results, or interfere with fair gameplay.',
                      ),
                      Bullet(
                        1,
                        'Do not use offensive, misleading, or inappropriate display names.',
                      ),
                      Bullet(
                        2,
                        'Do not upload content that is illegal, abusive, infringing, or otherwise inappropriate.',
                      ),
                      Bullet(
                        3,
                        'Do not disrupt, damage, or attempt unauthorized access to the app, its servers, or related services.',
                      ),
                      Bullet(
                        4,
                        'Do not reverse engineer, modify, copy, or redistribute the application except where permitted by law.',
                      ),
                      Bullet(
                        5,
                        'Do not use bots, scripts, or automated methods to gain an unfair advantage or misuse the service.',
                      ),
                    ],
                  ),
                ),
                const CardWidget(
                  index: 4,
                  icon: Icons.people_outline,
                  title: 'Rooms and Multiplayer Gameplay',
                  description:
                      'The app provides single-player gameplay against computer-controlled players and online multiplayer rooms. Room creation, joining, and gameplay may require an internet connection. You agree to behave respectfully and not disrupt other players. Room availability and connectivity may be affected by network or service interruptions.',
                ),

                const CardWidget(
                  index: 5,
                  icon: Icons.account_circle_outlined,
                  title: 'Profile and User Content',
                  description:
                      'You may choose a display name and, where available, provide a profile picture. You are responsible for the content you submit and must have the rights needed to use it. Profile information may be visible to other players. We may remove content or restrict access when reasonably necessary to address violations, abuse, or security concerns.',
                ),

                const CardWidget(
                  index: 6,
                  icon: Icons.emoji_events_outlined,
                  title: 'Game Rules and Results',
                  description:
                      'Players are responsible for following the displayed game rules and claiming winning patterns correctly. Game results and room state may depend on server communication, connectivity, and validation. We may correct or invalidate results affected by technical errors, cheating, or misuse.',
                ),

                const CardWidget(
                  index: 7,
                  icon: Icons.campaign_outlined,
                  title: 'Advertisements and Third-Party Services',
                  description:
                      'The app may display advertisements provided by Google AdMob and may use third-party services such as Google, Firebase, and Supabase to support authentication, app functionality, diagnostics, and data storage. Your use of third-party services may also be subject to their own terms and privacy policies.',
                ),

                const CardWidget(
                  index: 8,
                  icon: Icons.wifi,
                  title: 'Availability and Updates',
                  description:
                      'Some features require an active internet connection. We do not guarantee that the app or any feature will always be available, uninterrupted, secure, or error-free. We may modify, suspend, or discontinue features and may release updates that you need to install to continue using the app.',
                ),
                const CardWidget(
                  index: 9,
                  icon: Icons.delete_outline,
                  title: 'Account Deletion',
                  description:
                      'If the app provides an in-app Delete Account option, you may use it to request deletion of your account and associated data. Uninstalling the app does not itself delete your account. Some information may be retained where required by law, for security, or to resolve disputes. See our Privacy Policy for details.',
                ),

                const CardWidget(
                  index: 10,
                  icon: Icons.copyright_outlined,
                  title: 'Intellectual Property',
                  description:
                      "The app's design, graphics, logos, text, software, and other materials are owned by the developer or their respective rights holders unless otherwise stated. You may not copy, reproduce, distribute, or create derivative works from these materials without permission, except where permitted by law.",
                ),
                const CardWidget(
                  index: 11,
                  icon: Icons.warning_amber_rounded,
                  title: 'Disclaimer',
                  description:
                      "The application is provided on an 'AS IS' and 'AS AVAILABLE' basis, to the extent permitted by applicable law. We make no guarantee that the app will be uninterrupted, error-free, or compatible with every device or network.",
                ),

                const CardWidget(
                  index: 12,
                  icon: Icons.gavel_outlined,
                  title: 'Limitation of Liability',
                  description:
                      'To the maximum extent permitted by applicable law, the developer will not be liable for indirect, incidental, special, consequential, or punitive damages, or for loss of data, arising from your use of or inability to use the application. Nothing in these terms excludes liability that cannot legally be excluded.',
                ),
                const CardWidget(
                  index: 13,
                  icon: Icons.update,
                  title: 'Changes to These Terms',
                  description:
                      'We may revise these Terms & Conditions from time to time. The updated version will be made available in the app or on our website with a revised update date. Your continued use of the app after the updated terms take effect means you accept the revised terms, to the extent permitted by law.',
                ),
                const CardWidget(
                  index: 14,
                  icon: Icons.email_outlined,
                  title: 'Contact Us',
                  child: SelectableText(
                    'housieconnect@gmail.com',
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 60),

                const Center(
                      child: Text(
                        '© 2026 Housie Game. All Rights Reserved.',
                        style: TextStyle(color: AppColors.grey),
                      ),
                    )
                    .animate(delay: 1800.ms)
                    .fadeIn(duration: 800.ms)
                    .slideY(begin: .2),
              ],
            ),
          ),
        ),
      ).animate().fadeIn(duration: 600.ms).slideY(begin: .08),
    );
  }

  Widget _header({required bool isMobile, required Function()? onTap}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!kIsWeb && isMobile)
          SafeArea(
            bottom: false,
            child:
                Row(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GlassContainer(
                          borderRadius: 12,
                          padding: EdgeInsets.zero,
                          margin: EdgeInsets.zero,
                          child: MaterialButton(
                            minWidth: 42,
                            height: 42,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.comfortable,
                            padding: EdgeInsets.zero,
                            onPressed: onTap,
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              color: AppColors.white,
                              size: 20,
                            ),
                          ),
                        ),

                        const Flexible(
                          child: Text(
                            'Terms & Conditions',
                            style: TextStyle(
                              fontSize: 32,
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    )
                    .animate()
                    .fadeIn(duration: 700.ms, curve: Curves.easeOut)
                    .slideY(
                      begin: .25,
                      end: 0,
                      duration: 700.ms,
                      curve: Curves.easeOutCubic,
                    ),
          )
        else
          const Text(
                'Terms & Conditions',
                style: TextStyle(
                  fontSize: 48,
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
              )
              .animate()
              .fadeIn(duration: 700.ms, curve: Curves.easeOut)
              .slideY(
                begin: .25,
                end: 0,
                duration: 700.ms,
                curve: Curves.easeOutCubic,
              ),

        const SizedBox(height: 10),

        const Text(
              'Last Updated • June 30, 2026',
              style: TextStyle(fontSize: 12, color: AppColors.grey),
            )
            .animate(delay: 250.ms)
            .fadeIn(duration: 600.ms)
            .slideY(begin: .15, end: 0),
      ],
    );
  }
}
