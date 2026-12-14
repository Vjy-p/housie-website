import 'package:housie_tambola/screens/homepage/sections/hero/hero_content.dart';
import 'package:housie_tambola/screens/homepage/sections/hero/phone_preview.dart';
import 'package:material_ui/material_ui.dart';

class DesktopHero extends StatelessWidget {
  const DesktopHero({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: HeroContent()),
        SizedBox(width: 60),
        Expanded(child: PhonePreview()),
      ],
    );
  }
}
