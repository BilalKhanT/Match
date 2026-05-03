import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/route/route_names.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF05070B),
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            const Positioned.fill(child: _BackgroundGlow()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Column(
                children: <Widget>[
                  const _TopBar(),
                  const Spacer(),
                  _VoiceOrb(
                    onTap: () {},
                  ),
                  const SizedBox(height: 34),
                  const _TitleBlock(),
                  const SizedBox(height: 46),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackgroundGlow extends StatelessWidget {
  const _BackgroundGlow();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[Color(0xFF0A0C12), Color(0xFF030407)],
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: -120,
            top: -80,
            child: Container(
              width: 320,
              height: 320,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: <Color>[Color(0x55B2001D), Color(0x00110509)],
                ),
              ),
            ),
          ),
          Positioned(
            right: -130,
            bottom: 20,
            child: Container(
              width: 330,
              height: 330,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: <Color>[Color(0x44260068), Color(0x00020408)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF13151B),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: const Icon(
            Icons.person_outline_rounded,
            color: Color(0xFFB5B8C6),
            size: 23,
          ),
        ),
      ],
    );
  }
}

class _VoiceOrb extends StatelessWidget {
  const _VoiceOrb({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 390,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          _ring(360, 0.12),
          _ring(300, 0.09),
          _ring(250, 0.08),
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 225,
              height: 225,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    Color(0xFFFFE7ED),
                    Color(0xFFEF4D63),
                    Color(0xFFC246C6),
                  ],
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: const Color(0xFFEA4057).withOpacity(0.45),
                    blurRadius: 52,
                    spreadRadius: 6,
                  ),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.mic_none_rounded,
                  size: 64,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ring(double size, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(opacity),
          width: 1.3,
        ),
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
              color: Colors.white,
              fontSize: 49,
              height: 1.06,
              letterSpacing: -1.1,
              fontWeight: FontWeight.w400,
            ),
            children: <InlineSpan>[
              TextSpan(text: 'How can I help,\n'),
              TextSpan(
                text: 'Ahmed?',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'TAP TO SPEAK',
          style: TextStyle(
            color: const Color(0xFF7C8192).withOpacity(0.95),
            fontSize: 13,
            letterSpacing: 2.8,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
