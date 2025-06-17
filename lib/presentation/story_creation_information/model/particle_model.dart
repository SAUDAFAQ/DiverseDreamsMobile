
import 'dart:math';

class ParticleModel {
  late double x;
  late double y;
  late double size;
  late double speed;
  late double opacity;

  final Random random;

  ParticleModel(this.random) {
    restart();
  }

  void restart() {
    x = random.nextDouble();
    y = random.nextDouble();
    size = random.nextDouble() * 20 + 5;
    speed = random.nextDouble() * 0.005 + 0.001;
    opacity = random.nextDouble() * 0.7 + 0.3;
  }

  void update() {
    y -= speed;

    if (y < -0.1) {
      restart();
      y = 1.1;
    }
  }
}
