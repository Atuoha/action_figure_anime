import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/gnome_model.dart';
import '../painters/ripple_painter.dart';
import '../widgets/gnome_page.dart';
import '../widgets/bottom_bar.dart';

class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key});

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen>
    with TickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _ambientRippleCtrl;
  late final AnimationController _burstCtrl;
  final List<AnimationController> _entranceCtrl = [];
  late final AnimationController _bottomBarCtrl;

  double _pageOffset = 0.0;
  int _settledPage = 0;
  bool _isSwiping = false;

  @override
  void initState() {
    super.initState();

    _pageController = PageController();
    _pageController.addListener(_onPageScroll);

    _ambientRippleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _burstCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );

    _bottomBarCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    for (int i = 0; i < gnomeList.length; i++) {
      _entranceCtrl.add(
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 1350),
        ),
      );
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _entranceCtrl[0].forward();
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) _bottomBarCtrl.forward();
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _ambientRippleCtrl.dispose();
    _burstCtrl.dispose();
    _bottomBarCtrl.dispose();
    for (final c in _entranceCtrl) c.dispose();
    super.dispose();
  }

  void _onPageScroll() {
    if (!_pageController.hasClients) return;
    final page = _pageController.page ?? 0.0;
    final fractional = (page - page.round()).abs();
    final newSwiping = fractional > 0.01;

    setState(() {
      _pageOffset = page;
      _isSwiping = newSwiping;
    });

    if (!newSwiping) {
      final landed = page.round().clamp(0, gnomeList.length - 1);
      if (landed != _settledPage) {
        _settledPage = landed;
        _burstCtrl.forward(from: 0);
        _entranceCtrl[_settledPage].forward(from: 0);
      }
    }
  }

  Color get _interpolatedBgColor {
    final floor = _pageOffset.floor().clamp(0, gnomeList.length - 1);
    final ceil = _pageOffset.ceil().clamp(0, gnomeList.length - 1);
    if (floor == ceil) return gnomeList[floor].bgColor;
    final t = Curves.easeInOut.transform(_pageOffset - floor);
    return Color.lerp(gnomeList[floor].bgColor, gnomeList[ceil].bgColor, t)!;
  }

  RippleStyle get _currentRippleStyle => gnomeList[_settledPage].rippleStyle;

  void _goNext() {
    if (_settledPage < gnomeList.length - 1) {
      _pageController.animateToPage(
        _settledPage + 1,
        duration: const Duration(milliseconds: 680),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _goPrev() {
    if (_settledPage > 0) {
      _pageController.animateToPage(
        _settledPage - 1,
        duration: const Duration(milliseconds: 680),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            RepaintBoundary(
              child: AnimatedBuilder(
                animation: Listenable.merge([_ambientRippleCtrl, _burstCtrl]),
                builder: (context, _) {
                  return SizedBox.expand(
                    child: ColoredBox(
                      color: _interpolatedBgColor,
                      child: CustomPaint(
                        painter: RipplePainter(
                          style: _currentRippleStyle,
                          animValue: _ambientRippleCtrl.value,
                          burstValue: _burstCtrl.value,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            PageView.builder(
              controller: _pageController,
              itemCount: gnomeList.length,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              itemBuilder: (context, index) {
                return RepaintBoundary(
                  child: GnomePage(
                    gnome: gnomeList[index],
                    entranceController: _entranceCtrl[index],
                    pageOffset: _pageOffset,
                    pageIndex: index,
                  ),
                );
              },
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _bottomBarCtrl,
                builder: (context, child) {
                  final t = CurvedAnimation(
                    parent: _bottomBarCtrl,
                    curve: Curves.easeOutCubic,
                  ).value;
                  return Transform.translate(
                    offset: Offset(0, (1 - t) * 80),
                    child: child,
                  );
                },
                child: BottomBar(
                  currentIndex: _settledPage,
                  totalCount: gnomeList.length,
                  gnome: gnomeList[_settledPage],
                  onPrev: _goPrev,
                  onNext: _goNext,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
