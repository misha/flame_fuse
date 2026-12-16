import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_fuse/flame_fuse.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

import 'package:flame_fuse_widgetbook/widgets/demo_frame.dart';

@UseCase(name: 'Hovering Squares', type: Fuse)
Widget buildHoveringSquaresDemo(_) {
  return DemoFrame(
    name: 'demos/hovering_squares',
    child: GameWidget(
      game: HoveringSquaresGame(),
    ),
  );
}

class HoveringSquaresGame extends FlameGame with Fuse {
  @override
  void fuse() {
    for (var x = -1; x <= 1; x += 1) {
      for (var y = -1; y <= 1; y += 1) {
        world.add(
          HoveringSquare() //
            ..position = Vector2(x * 150, y * 150),
        );
      }
    }
  }
}

class HoveringSquare extends RectangleComponent
    with //
        Fuse,
        HoverCallbacks,
        FuseHovers,
        FusePointers {
  HoveringSquare()
    : super(
        anchor: .center,
        size: .all(100),
      );

  @override
  void fuse() {
    //
    // Colors (green by default, yellow while hovered, blue when a click cancels the hover)
    //

    paint.color = Colors.green;

    fuseHoverEffect(() {
      paint.color = Colors.yellow;

      return () {
        paint.color = Colors.green;
      };
    });

    fuseHoverCancel(() {
      paint.color = Colors.blue;
    });

    //
    // Rotation (spins while hovered)
    //

    fuseHoverUpdate((dt) {
      angle += (pi / 2) * dt;
    });

    //
    // Pointer (a red dot follows the pointer inside the square)
    //

    final dot = CircleComponent(
      anchor: .center,
      radius: 5,
      paint: Paint()..color = Colors.transparent,
    );

    add(dot);

    fusePointerMove((event) {
      dot.position = event.localPosition;
      dot.paint.color = Colors.red;
    });

    fusePointerMoveStop((_) {
      dot.paint.color = Colors.transparent;
    });
  }
}
