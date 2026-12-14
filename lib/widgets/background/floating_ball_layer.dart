import 'dart:math';

import 'package:housie_tambola/models/ball_model.dart';
import 'package:housie_tambola/widgets/background/tambola_ball.dart';
import 'package:material_ui/material_ui.dart';

class FloatingBallLayer extends StatefulWidget {
  const FloatingBallLayer({super.key});

  @override
  State<FloatingBallLayer> createState() => _FloatingBallLayerState();
}

class _FloatingBallLayerState extends State<FloatingBallLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  late final List<BallModel> balls;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();

    final random = Random();

    balls = List.generate(18, (_) => BallModel.random(random));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) {
        return Stack(
          children: balls.map((ball) {
            final wave = sin(controller.value * pi * 2 * ball.speed);

            return Positioned(
              left: ball.position.dx * size.width,
              top: ball.position.dy * size.height + wave * 20,
              child: Transform.rotate(
                angle: controller.value + ball.rotation,
                child: Opacity(
                  opacity: .18,
                  child: TambolaBall(number: ball.number, size: ball.size),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
