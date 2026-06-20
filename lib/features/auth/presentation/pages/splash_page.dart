import 'dart:math';
import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/core/services/storage_helper.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/features/auth/data/datasources/auth_remote_data_source.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<double> _textSlide;
  late Animation<double> _textFade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200));

    _logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.elasticOut)),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.3, curve: Curves.easeIn)),
    );
    _textSlide = Tween<double>(begin: 30, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.7, curve: Curves.easeOutCubic)),
    );
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.7, curve: Curves.easeIn)),
    );

    _controller.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkAuth());
  }

  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(milliseconds: 2800));
    final token = await sl<StorageHelper>().getToken();
    if (!mounted) return;
    if (token != null && token.isNotEmpty) {
      try {
        final usersResponse = await sl<AuthRemoteDataSource>().getAllUsers();
        if (usersResponse.isNotEmpty && mounted) {
          context.go(AppRoutes.main);
        } else {
          await sl<StorageHelper>().removeToken();
          if (mounted) context.go(AppRoutes.login);
        }
      } catch (_) {
        await sl<StorageHelper>().removeToken();
        if (mounted) context.go(AppRoutes.login);
      }
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [cs.primary, cs.primary.withValues(alpha: 0.85), cs.primary.withValues(alpha: 0.7)],
          ),
        ),
        child: Stack(
          children: [
            ...List.generate(6, (i) => _buildParticle(cs, i)),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 3),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => Opacity(
                    opacity: _logoFade.value,
                    child: Transform.scale(
                      scale: _logoScale.value,
                      child: Container(
                        padding: EdgeInsets.all(20.r),
                        decoration: BoxDecoration(
                          color: cs.onPrimary.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset('assets/images/shopping-cart.png', width: 100.w, height: 100.h),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => Opacity(
                    opacity: _textFade.value,
                    child: Transform.translate(
                      offset: Offset(0, _textSlide.value),
                      child: Column(
                        children: [
                          Text('Quick Shop', style: context.theme.textTheme.displayLarge?.copyWith(
                            color: cs.onPrimary, fontWeight: FontWeight.bold, letterSpacing: 1.2,
                          )),
                          SizedBox(height: 8.h),
                          Text('Discover. Shop. Enjoy.', style: context.theme.textTheme.titleMedium?.copyWith(
                            color: cs.onPrimary.withValues(alpha: 0.8), letterSpacing: 2,
                          )),
                        ],
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 2),
                Padding(
                  padding: EdgeInsets.only(bottom: 48.h),
                  child: Column(
                    children: [
                      SizedBox(width: 28.r, height: 28.r,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5, valueColor: AlwaysStoppedAnimation(cs.onPrimary.withValues(alpha: 0.7)),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text('Loading...', style: context.theme.textTheme.bodySmall?.copyWith(
                        color: cs.onPrimary.withValues(alpha: 0.5), letterSpacing: 1,
                      )),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParticle(ColorScheme cs, int index) {
    final random = Random(index * 7);
    final size = random.nextDouble() * 6 + 3;
    final left = random.nextDouble() * 100;
    final top = random.nextDouble() * 100;

    return Positioned(
      left: left.w,
      top: top.h,
      child: _Particle(
        listenable: _controller,
        size: size.r,
        offset: random.nextDouble() * 50,
        speed: random.nextDouble() * 2 + 1.5,
      ),
    );
  }
}

class _Particle extends AnimatedWidget {
  final double size;
  final double offset;
  final double speed;

  const _Particle({
    required super.listenable,
    required this.size,
    required this.offset,
    required this.speed,
  });

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;
    final opacity = (sin((animation.value + offset) * pi * 2 * speed) + 1) / 2 * 0.4;

    return Opacity(
      opacity: opacity,
      child: Container(width: size, height: size, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
    );
  }
}
