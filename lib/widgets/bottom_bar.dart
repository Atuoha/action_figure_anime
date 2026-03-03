import 'package:flutter/material.dart';
import '../models/gnome_model.dart';
import 'page_dots.dart';

class BottomBar extends StatelessWidget {
  final int currentIndex;
  final int totalCount;
  final GnomeModel gnome;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const BottomBar({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    required this.gnome,
    required this.onPrev,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final isLastPage = currentIndex == totalCount - 1;
    final isFirstPage = currentIndex == 0;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
      ),
      padding: EdgeInsets.fromLTRB(28, 18, 28, 18 + bottomInset),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Let's Go",
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
          PageDots(
            count: totalCount,
            current: currentIndex,
            activeColor: Colors.white,
            inactiveColor: Colors.white24,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isFirstPage)
                GestureDetector(
                  onTap: onPrev,
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.chevron_left_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: isLastPage ? null : onNext,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    color: isLastPage ? Colors.grey : Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
