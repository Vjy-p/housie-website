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

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
                  icon: Icons.info_outline,
                  title: 'Information We Collect',
                  child: Column(
                    children: [
                      Bullet(
                        0,
                        'Account information received through Google Sign-In, such as your name, email address, profile picture (if available), and Google account identifier.',
                      ),
                      Bullet(
                        1,
                        'A Firebase Authentication user ID used to identify your account.',
                      ),
                      Bullet(
                        2,
                        'Display name and profile information you provide or update in the app.',
                      ),
                      Bullet(
                        3,
                        'Gameplay information including rooms, tickets, scores, wins and leaderboards.',
                      ),
                      Bullet(
                        4,
                        'Crash reports, diagnostics and device/app information.',
                      ),
                      Bullet(5, 'Analytics information about app usage.'),
                      Bullet(
                        6,
                        'Advertising identifiers and related information used by Google AdMob, where applicable.',
                      ),
                    ],
                  ),
                ),
                const CardWidget(
                  index: 1,
                  icon: Icons.lock_outline,
                  title: 'Google Sign-In and Authentication',
                  description:
                      "You sign in using your Google account. When you choose Google Sign-In, Google shares basic account information with our authentication provider, Firebase Authentication, such as your name, email address, profile picture (if available), and a unique account identifier. We use this information to authenticate you, create or access your Housie account, and associate your game activity with that account. We do not receive or store your Google account password. Google Sign-In is subject to Google's terms and privacy policy.",
                ),

                const CardWidget(
                  index: 2,
                  icon: Icons.person_outline,
                  title: 'Profile Information',
                  description:
                      'Your Google account name and profile picture may be used to populate your in-app profile. You may also provide or update your display name and profile picture in the app. Information shown in rooms, gameplay and leaderboards may be visible to other players.',
                ),

                const CardWidget(
                  index: 3,
                  icon: Icons.sports_esports,
                  title: 'How We Use Your Information',
                  child: Column(
                    children: [
                      Bullet(
                        0,
                        'Authenticate you and maintain your account using Google Sign-In and Firebase Authentication.',
                      ),
                      Bullet(
                        1,
                        'Provide online multiplayer gameplay and manage rooms.',
                      ),
                      Bullet(
                        2,
                        'Save game activity, scores, wins and leaderboards.',
                      ),
                      Bullet(
                        3,
                        'Display player names and relevant profile information to other players.',
                      ),
                      Bullet(
                        4,
                        'Help prevent abuse, cheating and unauthorized activity.',
                      ),
                      Bullet(5, 'Analyze crashes and improve app performance.'),
                      Bullet(6, 'Display Google AdMob advertisements.'),
                    ],
                  ),
                ),

                const CardWidget(
                  index: 4,
                  icon: Icons.campaign_outlined,
                  title: 'Advertising',
                  description:
                      "The app uses Google AdMob to display advertisements. AdMob may collect or use device identifiers, approximate location and advertising interaction information, subject to your device settings, consent choices and Google's policies. Depending on applicable requirements and your choices, advertisements may be personalized or non-personalized. You can manage ad-related settings through your device and Google settings.",
                ),
                const CardWidget(
                  index: 5,
                  icon: Icons.analytics_outlined,
                  title: 'Analytics',
                  description:
                      'Firebase Analytics may collect app usage and interaction information, while Firebase Crashlytics may collect crash reports and diagnostic information. We use these services to understand app performance, fix errors and improve the user experience.',
                ),

                const CardWidget(
                  index: 6,
                  icon: Icons.notifications_active_outlined,
                  title: 'Notifications',
                  description:
                      'Firebase Cloud Messaging (FCM) may be used for gameplay notifications and announcements.',
                ),

                const CardWidget(
                  index: 7,
                  icon: Icons.storage_outlined,
                  title: 'Data Storage',
                  description:
                      'Account and authentication information is handled through Firebase Authentication. Depending on the feature, gameplay and room information may be stored and processed using Firebase and Supabase. Data is retained for as long as needed to provide the service, meet legitimate operational needs, or comply with applicable legal requirements. Deleting your account may remove or de-identify associated data, subject to technical and legal retention requirements.',
                ),

                const CardWidget(
                  index: 8,
                  icon: Icons.share_outlined,
                  title: 'Data Sharing',
                  child: Column(
                    children: [
                      Bullet(
                        0,
                        'Google services, including Google Sign-In, Firebase Authentication, Firebase Analytics, Crashlytics and Firebase Cloud Messaging, as applicable.',
                      ),
                      Bullet(1, 'Google AdMob for advertising.'),
                      Bullet(
                        2,
                        'Supabase for online gameplay and related data.',
                      ),
                    ],
                  ),
                ),

                const CardWidget(
                  index: 9,
                  icon: Icons.child_care_outlined,
                  title: "Children's Privacy",
                  description:
                      'Housie is intended for a general audience and is not designed to knowingly collect personal information from children in violation of applicable law. If you are a parent or guardian and believe a child has provided personal information, contact us at housieconnect@gmail.com so we can review the request and take appropriate action.',
                ),

                const CardWidget(
                  index: 10,
                  icon: Icons.security,
                  title: 'Data Security',
                  description:
                      'We use industry-standard security measures and encrypted connections.',
                ),

                const CardWidget(
                  index: 11,
                  icon: Icons.delete_outline,
                  title: 'Your Rights',
                  description:
                      'You may request deletion of your Housie account and associated data using the account deletion option in the app, if available, or by contacting housieconnect@gmail.com. Signing out or removing the app does not by itself delete your account or stored data. We may retain limited information where required for legal, security, fraud-prevention or legitimate operational purposes.',
                ),

                const CardWidget(
                  index: 12,
                  icon: Icons.update,
                  title: 'Changes',
                  description:
                      "We may update this Privacy Policy periodically. We will revise the 'Last Updated' date when changes are made. Continued use of the app after an update means you acknowledge the updated policy, to the extent permitted by applicable law.",
                ),

                const CardWidget(
                  index: 13,
                  icon: Icons.email_outlined,
                  title: 'Contact',
                  child: SelectableText(
                    'housieconnect@gmail.com',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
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
                            'Privacy Policy',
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
                'Privacy Policy',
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
              style: TextStyle(
                fontSize: 12,
                color: AppColors.grey,
                fontWeight: FontWeight.normal,
              ),
            )
            .animate(delay: 250.ms)
            .fadeIn(duration: 600.ms)
            .slideY(begin: .15, end: 0),
      ],
    );
  }
}
