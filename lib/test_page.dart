import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestPage extends HookWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final offset = useState(Offset.zero);
    return Scaffold(
      body: SizedBox(
        width: 1.sw,
        height: 1.sh,
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 500),
              top: offset.value.dy,
              left: offset.value.dx,
              right: 0,
              bottom: 0,
              child: SizedBox.square(
                dimension: 100,
                child: Draggable(
                  onDragEnd: (details) {
                    print('[test_page] onDragEnd: ${details.offset}');
                    offset.value = details.offset;
                  },
                  feedbackOffset: offset.value,
                  feedback: Container(
                    width: 100,
                    height: 100,
                    color: Colors.blue.withOpacity(0.5),
                    child: const Center(
                      child: Text(
                        'Dragging...',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  childWhenDragging: SizedBox.square(
                    dimension: 100,
                    child: FittedBox(
                      child: Container(
                        width: 100,
                        height: 100,
                        color: Colors.blue.withOpacity(0.5),
                      ),
                    ),
                  ),
                  onDraggableCanceled: (_, __) {
                    print('Drag Canceled');
                  },
                  child: const SizedBox.square(
                    dimension: 100,
                    child: FittedBox(
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: Colors.blue),
                        child: Center(
                          child: Text(
                            'Drag Me',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
