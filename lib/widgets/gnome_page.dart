import 'package:flutter/material.dart';
import '../models/gnome_model.dart';
import 'glass_button.dart';
import 'profile_avatar.dart';
import 'rating_badge.dart';
import 'animated_character.dart';
import 'win_rate_section.dart';
import 'fade_slide_in.dart';
import 'scale_bounce_in.dart';

class GnomePage extends StatelessWidget {
  final GnomeModel gnome;
  final AnimationController entranceController;
  final double pageOffset;
  final int pageIndex;

  const GnomePage({
    super.key,
    required this.gnome,
    required this.entranceController,
    required this.pageOffset,
    required this.pageIndex,
  });

  double get _presence {
    final diff = (pageOffset - pageIndex).abs().clamp(0.0, 1.0);
    return 1.0 - diff;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topPad = MediaQuery.of(context).padding.top;
    final presence = _presence;
    final parallaxX = (pageOffset - pageIndex) * size.width * 0.10;

    return AnimatedBuilder(
      animation: entranceController,
      builder: (context, _) {
        return Transform.translate(
          offset: Offset(parallaxX, 0),
          child: Opacity(
            opacity: presence.clamp(0.0, 1.0),
            child: Stack(
              children: [
                Positioned(
                  top: topPad + 14,
                  left: 18,
                  child: FadeSlideIn(
                    controller: entranceController,
                    delay: 0.00,
                    duration: 0.28,
                    slideFrom: const Offset(-1, 0),
                    slideDistance: 30,
                    child: GlassButton(
                      icon: Icons.chevron_left_rounded,
                      color: gnome.textColor,
                    ),
                  ),
                ),
                Positioned(
                  top: topPad + 14,
                  right: 18,
                  child: FadeSlideIn(
                    controller: entranceController,
                    delay: 0.04,
                    duration: 0.28,
                    slideFrom: const Offset(1, 0),
                    slideDistance: 30,
                    child: ProfileAvatar(bgColor: gnome.bgColor),
                  ),
                ),
                Positioned(
                  top: topPad + 70,
                  left: 28,
                  right: 110,
                  child: FadeSlideIn(
                    controller: entranceController,
                    delay: 0.08,
                    duration: 0.38,
                    slideFrom: const Offset(-1, 0),
                    slideDistance: 45,
                    child: Text(
                      gnome.name,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: gnome.textColor,
                        height: 1.12,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: topPad + 148,
                  left: 28,
                  child: FadeSlideIn(
                    controller: entranceController,
                    delay: 0.16,
                    duration: 0.32,
                    slideFrom: const Offset(-1, 0),
                    slideDistance: 35,
                    child: Text(
                      gnome.subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: gnome.textColor.withOpacity(0.65),
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: topPad + 175,
                  left: 28,
                  child: ScaleBounceIn(
                    controller: entranceController,
                    delay: 0.22,
                    duration: 0.42,
                    child: RatingBadge(
                      rating: gnome.rating,
                      textColor: gnome.textColor,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: size.height * 0.17,
                  bottom: 118,
                  child: AnimatedCharacter(
                    gnome: gnome,
                    entranceController: entranceController,
                    pageOffset: pageOffset,
                    pageIndex: pageIndex,
                  ),
                ),
                Positioned(
                  bottom: 128,
                  left: 0,
                  right: 0,
                  child: WinRateSection(
                    gnome: gnome,
                    controller: entranceController,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
