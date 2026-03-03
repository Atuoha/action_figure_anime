import 'package:flutter/material.dart';

enum RippleStyle { flame, ice, fire, poison }

class GnomeModel {
  final String name;
  final String subtitle;
  final double rating;
  final int winRate;
  final Color bgColor;
  final Color textColor;
  final Color accentColor;
  final String imagePath;
  final RippleStyle rippleStyle;
  final IconData characterIcon;

  const GnomeModel({
    required this.name,
    required this.subtitle,
    required this.rating,
    required this.winRate,
    required this.bgColor,
    required this.textColor,
    required this.accentColor,
    required this.imagePath,
    required this.rippleStyle,
    required this.characterIcon,
  });
}

final List<GnomeModel> gnomeList = [
  const GnomeModel(
    name: 'Flame\nGold Gnome',
    subtitle: 'Victim flames',
    rating: 9.5,
    winRate: 93,
    bgColor: Color(0xFFFFC107),
    textColor: Colors.black,
    accentColor: Color(0xFFFF6F00),
    imagePath: 'assets/images/1.png',
    rippleStyle: RippleStyle.flame,
    characterIcon: Icons.local_fire_department,
  ),
  const GnomeModel(
    name: 'Ice Diamond\nGnome',
    subtitle: 'Cold kingdom',
    rating: 9.1,
    winRate: 69,
    bgColor: Color(0xFF7C4DFF),
    textColor: Colors.white,
    accentColor: Color(0xFF311B92),
    imagePath: 'assets/images/2.png',
    rippleStyle: RippleStyle.ice,
    characterIcon: Icons.ac_unit,
  ),
  const GnomeModel(
    name: 'Fire Ruby\nGnome',
    subtitle: 'Fire lightning',
    rating: 7.9,
    winRate: 84,
    bgColor: Color(0xFFE53935),
    textColor: Colors.white,
    accentColor: Color(0xFFB71C1C),
    imagePath: 'assets/images/3.png',
    rippleStyle: RippleStyle.fire,
    characterIcon: Icons.flash_on,
  ),
  const GnomeModel(
    name: 'Poisonous\nSteel Gnome',
    subtitle: 'Emerald kingdom',
    rating: 9.1,
    winRate: 95,
    bgColor: Color(0xFF66BB6A),
    textColor: Colors.black,
    accentColor: Color(0xFF1B5E20),
    imagePath: 'assets/images/4.png',
    rippleStyle: RippleStyle.poison,
    characterIcon: Icons.eco,
  ),
];
